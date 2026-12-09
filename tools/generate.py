#!/usr/bin/env python3
"""Generator: Ontario e-Laws API cache -> Lean shards + results.

Usage:
  python3 tools/generate.py parse   # parse cached doc JSON, write src-data/cache.json
  python3 tools/generate.py emit    # from cache: write OnLaw/Index.lean, Gen/*.lean, results/*
  python3 tools/generate.py all

Source: the cache written by tools/fetch.py from the official
e-Laws API (https://www.ontario.ca/laws/api/v2/legislation).
The fetched law is NOT vendored into this repo; see REPRODUCE.md.

Semantics mirror OnLaw/Basic.lean exactly:
  internalFaults: extracted internal refs whose target (context,
                  label) pair is not the section identity at its
                  claimed position in the same instrument. Section
                  identity is the pair, never the label alone
                  (MODEL.md I1).
  externalFaults: extracted external refs whose target (an e-Laws
                  alias when the cited name resolves against the
                  same language's instrument index, else the name as
                  written) is not at its claimed index position.
  defRefFaults:   "definition of ..." refs whose term is not defined
                  in the same instrument.
Duplicate designations and EN/FR divergences are executable checks
only (this script); they are reported in results/, not proved in Lean.

How the HTML is read (the e-Laws content field):
  Blocks are <p> elements. Class names carry the structure:
  section, subsection, paragraph, subpara, clause, subclause,
  definition (regulations use -e suffixed variants of the same
  names). Blocks classed amendments / footnoteLeft are amendment
  history and are skipped. Blocks whose class starts with Y are
  not-yet-in-force replacement text printed in the consolidation
  and are skipped (counted in the parse log). TOC blocks (toc,
  TOCid, TOCpartCenter, TOCheadCenter) are skipped. A heading block
  whose text starts with SCHEDULE (EN) or ANNEXE (FR) opens a new
  schedule context; schedules restart section numbering.

How references are extracted (the source tags none of them):
  From the visible text of each section and its subdivisions, with
  citation spans (amendment credits) removed and italic instrument
  names wrapped in markers. Patterns, EN:
    external: "section N of the <i>Name</i>", and the unmarked form
              "section N of the Name Act/Code/Charter ..."
    internal: "section N" with no named instrument, "section N of
              this Act / of the Act", "subsection N (k)"
    defRef:   "definition of “term”"
  FR mirrors this with article / paragraphe / « ... » /
  "définition de « term »". The measured precision of this
  extraction on a hand-judged sample is in results/precision.json
  (tools/precision.py). The Lean proofs are exact for the extracted
  data; the extraction is code, not proof, and the README says so.
"""
import argparse, json, os, re, sys
from html.parser import HTMLParser

# ---------------- HTML block extraction ----------------

SKIP_CLASSES = {"amendments", "footnoteLeft", "toc", "TOCid",
                "TOCpartCenter", "TOCheadCenter", "MsoNormalTable",
                "chapter", "shorttitle", "headnote", "Yheadnote",
                "Pnote", "table", "tablebold"}
SUB_KINDS = {"subsection": "ss", "paragraph": "p", "subpara": "sp",
             "clause": "cl", "subclause": "scl", "defclause": "cl",
             "definition": "def", "firstdef": "def",
             "subsubpara": "ssp", "subsubclause": "ssc",
             "defparagraph": "cl", "defsubclause": "cl"}

def base_class(cl):
    # e-Laws suffixes its block classes by language edition:
    # "-e" in English regulations, "-f" in French ones. Both are
    # the same classes. (Model audit F1: the -f forms were not
    # stripped, and French regulations lost their subdivisions
    # and definitions wholesale.)
    return cl[:-2] if cl.endswith(("-e", "-f")) else cl

class BlockParser(HTMLParser):
    """Flatten e-Laws HTML into block records in document order.
    A block is a <p> element: its class list, its visible text with
    citation/amendment spans removed, and italic runs wrapped in
    « » markers (for instrument-name citation patterns)."""
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.blocks = []
        self.cur = None          # current <p> block dict
        self.skip_depth = 0      # inside a skipped subtree
        self.italic = 0
        self.stack = []
        self.table_depth = 0

    def _close_block(self):
        text = " ".join("".join(self.cur["text"]).split())
        self.blocks.append({"classes": self.cur["classes"], "text": text,
                            "intable": self.cur["intable"]})
        self.cur = None

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        classes = (a.get("class") or "").split()
        if tag == "table":
            self.table_depth += 1
        if tag == "p":
            # A <p> always opens a new block; if one is still open
            # (malformed source), close it first. Model audit F2:
            # English e-Laws credit spans routinely straddle the
            # paragraph end ("<span class=citation>...</p></span>"),
            # and a skip counter that consumed the </p> merged the
            # next block into this one, silently deleting sections.
            if self.cur is not None:
                self._close_block()
            self.cur = {"classes": classes, "text": [], "skipstack": [],
                        "italic": 0, "intable": self.table_depth > 0}
            return
        if self.cur is None:
            return
        # inside a block
        if self.cur["skipstack"]:
            if tag not in ("br", "img", "hr", "wbr"):
                self.cur["skipstack"].append(tag)
            return
        if any(base_class(c) in ("citation", "amendments")
               for c in classes):
            self.cur["skipstack"] = [tag]
            return
        if tag == "i":
            self.cur["italic"] += 1
            self.cur["text"].append("«")

    def handle_endtag(self, tag):
        if tag == "table" and self.table_depth:
            self.table_depth -= 1
        if self.cur is None:
            return
        if tag == "p":
            # A </p> always closes the block, whatever the skip
            # state: the skipped subtree may straddle the boundary.
            self._close_block()
            return
        if self.cur["skipstack"]:
            if tag in self.cur["skipstack"]:
                while self.cur["skipstack"]:
                    if self.cur["skipstack"].pop() == tag:
                        break
            return
        if tag == "i" and self.cur["italic"]:
            self.cur["italic"] -= 1
            self.cur["text"].append("»")

    def handle_data(self, data):
        if self.cur is not None and not self.cur["skipstack"]:
            self.cur["text"].append(data)

SEC_LABEL = re.compile(r"^\s*(\d+(?:\.\d+)*[A-Z]?(?:\s*(?:-|\u2013|\u2014|\u00e0|\band\b|\bet\b|\bto\b)\s*\d+(?:\.\d+)*[A-Z]?)?)\s*[.)]?\s")
# Combined labels as actually printed: "97.-132." (a period
# before the hyphen), "257.41 - 257. 43" (a space after the
# dot in the second part), "257.26, 257.27" (a comma pair),
# "8 et 9", "322 à 326".
COMBINED_LABEL = re.compile(
    r"^\s*(\d+(?:\.\d+)*[A-Z]?)\.?\s*"
    r"(-|\u2013|\u2014|\u00e0|,|\band\b|\bet\b|\bto\b)\s*"
    r"(\d+(?:\.\s*\d+)*[A-Z]?)\.?\s*[.)]?\s")

def expand_label(label):
    """Split a combined or ranged section label into the
    individual designations it covers: "69-76" -> 69..76,
    "42.2-42.6" -> 42.2..42.6, "12.1.1 \u00e0 12.1.6" -> the six,
    "8 et 9" -> 8, 9. Returns None when the label is not a
    splittable combination (different dotted prefixes, a
    letter suffix, or a descending range). Combined labels
    are split in both languages before any English/French
    comparison (federal lesson, Dec 8, 2026): the two
    consolidations print the same repealed ranges in
    different combined forms, and an unsplit range label
    manufactures false divergences."""
    m = re.match(r"^(\d+(?:\.\d+)*)\s*(,|and|et)\s*(\d+(?:\.\d+)*)$",
                 label.strip())
    if m:
        # a pair: exactly the two designations named
        return [m.group(1), m.group(3)]
    m = re.match(r"^(\d+(?:\.\d+)*)\s*(?:-|\u2013|\u2014|\u00e0|to)\s*(\d+(?:\.\d+)*)$",
                 label.strip())
    if not m:
        return None
    a, b = m.group(1), m.group(2)
    pa, pb = a.split("."), b.split(".")
    if pa[:-1] != pb[:-1] or not pa[-1].isdigit() or not pb[-1].isdigit():
        return None
    lo, hi = int(pa[-1]), int(pb[-1])
    if hi <= lo or hi - lo > 400:
        return None
    prefix = ".".join(pa[:-1])
    return [((prefix + ".") if prefix else "") + str(n)
            for n in range(lo, hi + 1)]

def canon_label(label):
    """Canonical form of a combined label that expand_label
    cannot split: a range whose endpoints cross a dotted
    prefix boundary ("11-11.2", "2.1-4", "13.6.3-13.9").
    The individual designations inside such a range cannot
    be enumerated arithmetically (11 to 11.2 steps by 0.1,
    but 2.1 to 4 does not), so the range stays one section,
    but its identity is spelled the same in both languages:
    the French "11 à 11.2" and the English "11-11.2" are the
    same combined label, canonical "11-11.2". Without this,
    the separator spelling alone manufactured paired
    divergence rows (handover audit C, item 2). Single
    hyphenated designations ("3-1.1" in O. Reg. 170/03) are
    unchanged: they are not two numeric designations joined
    by a range separator in the source's spelling, and the
    canonical form of a label with no separator is itself.
    A label is only rewritten when it parses as two numeric
    designations joined by a range separator AND
    expand_label declined to split it."""
    m = re.match(r"^(\d+(?:\.\d+)*)\s*(?:-|\u2013|\u2014|\u00e0|to)\s*(\d+(?:\.\d+)*)$",
                 label.strip())
    if not m:
        return label
    return f"{m.group(1)}-{m.group(2)}"
SUB_LABEL = {
    "ss": re.compile(r"^\s*\((\d+)\)"),
    "p": re.compile(r"^\s*\(([a-z]+)\)"),
    "sp": re.compile(r"^\s*\(([ivxlcdm]+)\)"),
    "cl": re.compile(r"^\s*\(([a-z]+)\)"),
    "scl": re.compile(r"^\s*\(([ivxlcdm]+)\)"),
    "ssp": re.compile(r"^\s*\(([ivxlcdm]+)\)"),
    "ssc": re.compile(r"^\s*\((\d+)\)"),
}
DEF_TERM = {"en": re.compile(r"^[“\"]([^”\"]{1,140})[”\"]"),
            "fr": re.compile(r"^[«\"]([^»\"]{1,140})[»\"]")}
# Definitions printed in running text, not in a definition
# block (MODEL R7, handover audit C item 3): a block opening
# with an optional clause label and a quoted term followed by
# a defining verb. Reprinted conventions define terms in
# lettered paragraphs ("(n) “internal transaction” means …")
# and formula sections define their symbols in equation and
# paragraph blocks ("“A” is the sum of …").
OWN_DEF = {
    "en": re.compile(r"^\s*(?:\([a-zA-Z0-9.]+\)\s*)?[“\"]([^”\"]{1,140})[”\"]"
                     r"\s+(?:means|includes|does not include)\b"),
    "fr": re.compile(r"^\s*(?:\([a-zA-Z0-9.]+\)\s*)?[«\"]([^»\"]{1,140})[»\"]"
                     r"\s+(?:s['’]entend|signifie|désigne|comprend)\b"),
}
OWN_DEF_LETTER = {
    "en": re.compile(r"^\s*(?:\([a-zA-Z0-9.]+\)\s*)?[“\"]([A-Z](?:\.\d+)?)[”\"]"
                     r"\s+is\b"),
    "fr": re.compile(r"^\s*(?:\([a-zA-Z0-9.]+\)\s*)?[«\"]([A-Z](?:\.\d+)?)[»\"]"
                     r"\s+(?:est|représente|correspond)\b"),
}

def own_def_term(text, lang):
    m = OWN_DEF[lang].match(text) or OWN_DEF_LETTER[lang].match(text)
    if not m:
        return ""
    return " ".join(m.group(1).split()).strip(" ,;")
# The designation after SCHEDULE/ANNEXE must be designation-shaped
# (a number, a decimal, or a single letter). Model audit F4c: the
# loose token let "Schedule of temporary shutdowns" open a context.
SCHED_HEAD = {"en": re.compile(r"^\s*SCHEDULE\s+(\d+(?:\.\d+)*[A-Z]?|[A-Z])\b", re.I),
              "fr": re.compile(r"^\s*ANNEXE\s+(\d+(?:\.\d+)*[A-Z]?|[A-Z])\b", re.I)}
SCHED_REVOKED = re.compile(
    r"^\s*(?:SCHEDULE|ANNEXE)\s+\S+\s+[-–:]?\s*(?:Revoked|Abrog)", re.I)

def is_revoked_sched(classes, text):
    return (any(c.lower().startswith("schedulerevoked") for c in classes)
            or bool(SCHED_REVOKED.match(text)))

def parse_doc(doc, lang):
    p = BlockParser()
    p.feed(doc.get("content") or "")
    sections, defs = [], []
    schedmap = {}
    orphans = []        # (ctx, text) runs with no section of their
                        # own: the text of a schedule that has no
                        # numbered sections (a form schedule, say).
                        # Sited by context alone, never merged
                        # into the front matter.
    orphan_buf = []
    cur = None          # current section dict
    ctx = "body"
    nsched = 0
    yblocks = 0
    pending_text = []   # text before first section (frontmatter refs)

    def flush_orphan():
        if orphan_buf:
            orphans.append((ctx, " ".join(orphan_buf)))
            orphan_buf.clear()
    table_units = []    # (site, text) for table text: references
                        # inside tables are a class of their own
                        # (federal lesson, Dec 8, 2026), extracted
                        # and counted separately, never mixed into
                        # the main reference classes and never in
                        # the Lean data.
    for b in p.blocks:
        if b.get("intable"):
            classes = [base_class(c) for c in b["classes"]]
            if any(c.startswith("Y") for c in b["classes"]):
                # a not-yet-in-force block inside a table:
                # excluded like every Y block, and counted
                # (model audit 2, finding N1)
                yblocks += 1
                continue
            # Table cell paragraphs are classed `table` in this
            # source: inside a real <table> they are table text
            # (the SKIP_CLASSES entry for `table` covers the Fire
            # Code's contents blocks, which are NOT in tables).
            # Only the contents classes are excluded here.
            if not any(c in ("toc", "TOCid", "TOCpartCenter",
                             "TOCheadCenter", "headnote")
                       for c in classes) and b["text"]:
                if cur is not None:
                    site = f"{cur['ctx']}:{cur['label']}"
                elif ctx != "body":
                    site = ctx
                else:
                    site = "frontmatter"
                if table_units and table_units[-1][0] == site:
                    table_units[-1][1] += " " + b["text"]
                else:
                    table_units.append([site, b["text"]])
            continue
        classes = [base_class(c) for c in b["classes"]]
        raw = b["classes"]
        if any(c.startswith("Y") for c in raw):
            yblocks += 1
            continue
        if any(c == "footnote" for c in classes):
            # Old-regulation HTML classes schedule headings as
            # footnote-e; other footnote-e blocks are notes. Honour
            # the heading, skip the notes.
            sm = SCHED_HEAD[lang].match(b["text"])
            if sm and len(b["text"]) < 90 and not is_revoked_sched(classes, b["text"]):
                flush_orphan()
                nsched += 1
                ctx = f"sch{nsched}"
                schedmap[sm.group(1).upper()] = ctx
                cur = None
            continue
        if any(c in SKIP_CLASSES for c in classes) or not b["text"]:
            # A schedule heading can hide inside history classes
            # (model audit F4a: statute/91r18's "schedule 2 HEALTH
            # PROFESSIONS PROCEDURAL CODE" carries footnoteLeft and
            # amendments classes). Test for it before skipping.
            sm = SCHED_HEAD[lang].match(b["text"])
            if sm and not is_revoked_sched(classes, b["text"]):
                flush_orphan()
                nsched += 1
                ctx = f"sch{nsched}"
                schedmap[sm.group(1).upper()] = ctx
                cur = None
            continue
        if "section" in classes:
            m = COMBINED_LABEL.match(b["text"])
            combined = None
            if m:
                a = re.sub(r"\s+", "", m.group(1))
                bb = re.sub(r"\s+", "", m.group(3))
                combined = expand_label(f"{a}{m.group(2)}{bb}")
                if not combined:
                    m = None
            if not m:
                m = SEC_LABEL.match(b["text"])
            if not m and cur is not None:
                # e-Laws reuses the section class for continuation
                # paragraphs of a long section (after a table or list)
                # and for repeal notes. They belong to the current
                # section, as a "cont" subdivision (the federal build
                # counts LIMS Continued* elements the same way).
                cur["subs"].append("cont:")
                cur["text"].append(b["text"])
                continue
            if not m:
                # Unlabeled section block before any section exists:
                # front matter, not a phantom empty-label section
                # (model audit F10).
                if ctx == "body" and not sections:
                    pending_text.append(b["text"])
                else:
                    orphan_buf.append(b["text"])
                continue
            flush_orphan()
            lab = combined[0] if combined else m.group(1)
            cur = {"ctx": ctx, "label": lab, "subs": [], "text": [b["text"]]}
            sections.append(cur)
            if combined:
                for extra in combined[1:]:
                    sections.append({"ctx": ctx, "label": extra,
                                     "subs": [], "text": []})
                continue
            # A combined or ranged label ("69-76", "8 et 9")
            # covers several designations: the block's text and
            # subdivisions stay with the first, and each further
            # designation becomes a label-only section, so the
            # English and French section sets compare exactly.
            parts = expand_label(lab)
            if parts:
                cur["label"] = parts[0]
                for extra in parts[1:]:
                    sections.append({"ctx": ctx, "label": extra,
                                     "subs": [], "text": []})
            else:
                cur["label"] = canon_label(lab)
            continue
        kind = next((SUB_KINDS[c] for c in classes if c in SUB_KINDS), None)
        if kind is not None and kind != "def":
            # A definition printed in running text (MODEL R7):
            # the term joins the instrument's defined terms,
            # though its block counts under its own kind. The
            # harvest runs whether or not a section is open:
            # reprinted conventions state their definitions in
            # lettered paragraphs under article headings, where
            # no section block is open, and gating the harvest
            # on an open section lost exactly those terms
            # (handover audit C item 3(d), statute/02i18
            # "internal transaction"; close-out fix, Dec 8, 2026).
            term = own_def_term(b["text"], lang)
            if term and term not in defs:
                defs.append(term)
        if kind is not None:
            if cur is None:
                # Subdivision before the first section: front
                # matter (model audit F10), not a phantom section.
                # A definition block here still states a term of
                # the instrument, so harvest it before dropping
                # the block (same close-out fix as above).
                if kind == "def":
                    dm = DEF_TERM[lang].match(b["text"])
                    term = " ".join(dm.group(1).split()).strip(" ,;") if dm else ""
                    if term and term not in defs:
                        defs.append(term)
                if ctx == "body" and not sections:
                    pending_text.append(b["text"])
                else:
                    orphan_buf.append(b["text"])
                continue
            if kind == "def":
                dm = DEF_TERM[lang].match(b["text"])
                term = " ".join(dm.group(1).split()).strip(" ,;") if dm else ""
                cur["subs"].append(f"def:{term}")
                if term:
                    defs.append(term)
            else:
                lm = SUB_LABEL[kind].match(b["text"])
                slab = f"({lm.group(1)})" if lm else ""
                cur["subs"].append(f"{kind}:{slab}")
            cur["text"].append(b["text"])
            continue
        # headings: schedule switch; everything else is running text.
        # A block classed "schedule" switches at any length (model
        # audit F4b: long convention titles ran past the 90-char
        # gate); other blocks keep the length gate so operative
        # text that opens with the word Schedule is not a heading.
        sm = SCHED_HEAD[lang].match(b["text"])
        if (sm and not is_revoked_sched(classes, b["text"])
                and (len(b["text"]) < 90 or "schedule" in classes)):
            flush_orphan()
            nsched += 1
            ctx = f"sch{nsched}"
            schedmap[sm.group(1).upper()] = ctx
            cur = None
            continue
        if cur is not None:
            cur["text"].append(b["text"])
        elif ctx == "body" and not sections:
            pending_text.append(b["text"])
        else:
            orphan_buf.append(b["text"])
    flush_orphan()
    for s in sections:
        s["text"] = " ".join(s["text"])
    return {"sections": sections, "defs": defs, "schedmap": schedmap,
            "orphans": orphans, "tableUnits": table_units,
            "frontmatter": " ".join(pending_text), "yblocks": yblocks,
            "nsched": nsched}

# ---------------- reference extraction ----------------

NUM = r"(\d+(?:\.\d+)*[A-Z]?)"
NUMNC = r"\d+(?:\.\d+)*[A-Z]?"
NUMLIST = "(" + NUMNC + r")(?:\s*(?:,|and|or|et|ou)\s+" + NUMNC + r")*"
EXT_MARKED = {
    "en": re.compile(r"(?<![A-Za-z])[Ss]ections?\s+" + NUMLIST + r"\s+of\s+the\s+«([^»]{3,140})»"),
    "fr": re.compile(r"[Aa]rticles?\s+" + NUMLIST + r"\s+(?:de\s+la|du|des)\s+«([^»]{3,140})»"),
}
EXT_PLAIN = {
    "en": re.compile(r"(?<![A-Za-z])[Ss]ections?\s+" + NUMLIST + r"\s+of\s+the\s+([A-Z][A-Za-zÀ-ÿ\'’\- ]{2,70}?(?:Act|Code|Charter|Constitution|Convention|Treaty))(?=[\s,.;:)»]|$)"),
    "fr": re.compile(r"[Aa]rticles?\s+" + NUMLIST + r"\s+de\s+la\s+([A-ZÀ-Þ][A-Za-zÀ-ÿ'’\- ]{2,70}?(?:Loi|Code|Charte|Constitution))(?=[\s,.;:)»]|$)"),
}
EXT_SUB_MARKED = {
    "en": re.compile(r"[Ss]ubsections?\s+" + NUM + r"\s*\([^)]*\)\s+(?:and\s+" + NUMNC + r"\s*\([^)]*\)\s+)?of\s+the\s+«([^»]{3,140})»"),
    "fr": re.compile(r"[Pp]aragraphes?\s+" + NUM + r"\s*\([^)]*\)\s+(?:et\s+" + NUMNC + r"\s*\([^)]*\)\s+)?(?:de\s+la|du|des)\s+«([^»]{3,140})»"),
}
INT_BARE = {
    "en": re.compile(r"(?<![A-Za-z])[Ss]ections?\s+" + NUM + r"\b(?![-]\d)"),
    "fr": re.compile(r"[Aa]rticles?\s+" + NUM + r"\b(?![-]\d)"),
}
# Clause-form citations carry their section number directly:
# "clause 5 (1) (b)" is s. 5(1)(b) of the same instrument, and
# "subparagraph 5 (1) (b) (ii)" likewise. (The golden corpus
# showed the section/subsection forms alone miss these.)
# A citation that names its schedule ("section 5 of Schedule 2",
# "article 5 de l'annexe 2") targets that schedule's context, not
# the citing one (MODEL R3's named-schedule clause). The target
# is recorded as "schN:label" with N the schedule's ordinal in
# the instrument, resolved through the parse's schedule map.
INT_SCHED = {
    "en": re.compile(r"(?<![A-Za-z])(?:[Ss]ections?|[Ss]ubsections?)\s+" + NUM + r"(?:\s*\([^)]*\))?\s+of\s+Schedule\s+(\d+(?:\.\d+)*[A-Z]?|[A-Z])\b"),
    "fr": re.compile(r"[Aa]rticles?\s+" + NUM + r"\s+de\s+l'annexe\s+(\d+(?:\.\d+)*[A-Z]?|[A-Z])\b"),
}
# "section 1 of this Schedule" / "article 1 de la présente
# annexe": the target is in the citing section's own context.
INT_SCHED_THIS = {
    "en": re.compile(r"(?<![A-Za-z])(?:[Ss]ections?|[Ss]ubsections?)\s+" + NUM + r"(?:\s*\([^)]*\))?\s+of\s+this\s+Schedule\b"),
    "fr": re.compile(r"[Aa]rticles?\s+" + NUM + r"\s+de\s+la\s+présente\s+annexe\b"),
}
# List citations: every number in the list is its own citation.
# "subsection 2 (1) or 2.1 (1)", "subsection 346 (2), 349 (6) or
# 353 (3) of the Act", "sections 17 and 45". The golden corpus
# showed the single-number forms alone miss the continuations.
SUBLIST_SPAN = {
    "en": re.compile(r"[Ss]ubsections?\s+" + NUM + r"\s*\([^)]*\)(?:\s*(?:,|and|or)\s+" + NUM + r"\s*\([^)]*\))+"),
    "fr": re.compile(r"[Pp]aragraphes?\s+" + NUM + r"\s*\([^)]*\)(?:\s*(?:,|et|ou)\s+" + NUM + r"\s*\([^)]*\))+"),
}
SECLIST_SPAN = {
    "en": re.compile(r"(?<![A-Za-z])[Ss]ections?\s+" + NUM + r"(?:\s*(?:,|and|or)\s+" + NUM + r")+(?!\s*\()"),
    "fr": re.compile(r"[Aa]rticles?\s+" + NUM + r"(?:\s*(?:,|et|ou)\s+" + NUM + r")+(?!\s*\()"),
}
INT_CLAUSE = {
    "en": re.compile(r"(?:[Cc]lauses?|[Ss]ubparagraphs?)\s+" + NUM + r"\s*\("),
    # French clause forms name the subdivision first and the
    # section second ("disposition 5 du paragraphe 3 (1)"), and
    # the section number is already caught by INT_SUB there.
    "fr": re.compile(r"(?!x)x"),
}
INT_SUB = {
    "en": re.compile(r"[Ss]ubsections?\s+" + NUM + r"\s*\("),
    "fr": re.compile(r"[Pp]aragraphes?\s+" + NUM + r"\s*\("),
}
DEFREF = {
    "en": re.compile(r"[Dd]efinitions?\s+of\s+[“\"]([^”\"]{1,140})[”\"]"),
    "fr": re.compile(r"[Dd]éfinitions?\s+de\s+[«\"]([^»\"]{1,140})[»\"]"),
}
# Words after a definition reference that place the definition
# in another instrument (MODEL R7): the federal statute book,
# or an instrument named in the italic « » markers. Matched
# only against the clause immediately following the term.
DEFREF_HOME = {
    "en": re.compile(r"of\s+the\s+Federal\s+Act|of\s+the\s+«[^»]{3,140}»"),
    "fr": re.compile(r"de\s+la\s+loi\s+fédérale|de\s+la\s+«[^»]{3,140}»|"
                     r"du\s+«[^»]{3,140}»"),
}
DEFREF_THAT_ACT = {
    "en": re.compile(r"^\s*,?\s*(?:in|under)\s+(?:subsection|section|clause|paragraph)\s+"
                     r"(\d+(?:\.\d+)*)(?:\s*\([^)]*\))?\s+of\s+that\s+Act"),
    "fr": re.compile(r"^\s*,?\s*(?:au|du|dans\s+le|dans\s+l')\s*(?:paragraphe|article)\s+"
                     r"(\d+(?:\.\d+)*)(?:\s*\([^)]*\))?\s+de\s+cette\s+loi"),
}
DEFREF_ANCHOR = {
    "en": r"(?:section|subsection)\s+NUM\s+of\s+the\s+Federal\s+Act",
    "fr": r"(?:article|paragraphe)\s+NUM\s+de\s+la\s+loi\s+fédérale",
}

def norm_name(s):
    s = s.replace("’", "'").replace(" ", " ")
    s = re.sub(r"\s+", " ", s).strip(" .,;:()")
    s = re.sub(r"\s*\((?:Canada|Can\.|Ontario)\)\s*$", "", s)
    return s.lower()

NAME_STOP = {"loi", "de", "sur", "les", "la", "le", "des", "du", "l", "d",
             "act", "code", "the", "of", "and", "et", "on", "pour", "par"}

def name_variants(nm):
    """Name forms under which an instrument may be cited. e-Laws
    French actName values are inverted ("municipalités (Loi de 2001
    sur les)"), while citations use the natural order ("Loi de 2001
    sur les municipalités"). Yield the name, its de-inversion, and a
    stopword-free token-set key used as a fallback index."""
    out = []
    n = norm_name(nm)
    if not n:
        return out
    out.append(("exact", n))
    # De-inversion must run on a form that still has its parentheses:
    # norm_name strips a trailing ")" as punctuation, which would
    # otherwise eat the inverted form's closing paren.
    raw = re.sub(r"\s+", " ", nm.replace("’", "'")).strip().lower()
    raw = re.sub(r"\s*\((?:canada|can\.|ontario)\)\s*$", "", raw)
    m = re.match(r"^(.*?)\s*\((.*?)\)\s*$", raw)
    if m:
        inner, head = m.group(2).strip(), m.group(1).strip()
        joined = inner + ("" if inner.endswith("'") else " ") + head
        out.append(("exact", norm_name(joined)))
        out.append(("exact", norm_name(inner)))
        # French acts are also cited in a year-free short form
        # ("Loi sur les municipalités" for the Loi de 2001 sur
        # les municipalités). Model audit F8: register the
        # de-inverted form with the year segment removed.
        short = re.sub(r"\s+de\s+\d{4}(?=\s+sur\b)", "", joined)
        if short != joined:
            out.append(("exact", norm_name(short)))
    toks = tuple(sorted(t for t in re.findall(r"[a-zà-ÿ0-9]+", n)
                        if t not in NAME_STOP))
    if toks:
        out.append(("tokens", toks))
    return out

def resolve_name(name_index, raw):
    """Resolve a cited instrument name to an index alias, or None.
    Exact normalized match first, then the stopword-free token-set
    fallback (unique keys only; the index builder drops collisions)."""
    n = norm_name(raw)
    if n in name_index["exact"]:
        return name_index["exact"][n]
    for kind, key in name_variants(raw):
        if kind == "tokens" and key in name_index["tokens"]:
            return name_index["tokens"][key]
    return None

# In a regulation, "section N of the Act" / "article N de la Loi"
# with no name attached cites the enabling Act (the regulation's
# interpretation section defines "the Act" that way), not the
# regulation itself.
EXT_ENABLING = {
    "en": re.compile(r"(?<![A-Za-z])[Ss]ections?\s+" + NUMLIST + r"\s+of\s+the\s+Act\b"),
    "fr": re.compile(r"[Aa]rticles?\s+" + NUMLIST + r"\s+de\s+la\s+Loi\b(?!\s+(?:sur|de|d'))"),
}
# Enabling citations in clause form ("clause 350 (5) (a) and
# subsection 350 (6) of the Act", either order): both numbers
# are citations of the enabling Act.
EXT_ENABLING_CLAUSE = {
    "en": re.compile(r"(?:[Cc]lauses?\s+" + NUM + r"\s*\([^)]*\)(?:\s*(?:,|or|and)?\s*\([^)]*\))*\s*(?:and|or)\s+(?:[Ss]ubsections?|[Ss]ections?)\s+" + NUM + r"\s*\([^)]*\)\s+of\s+the\s+Act\b"
                     r"|(?:[Ss]ubsections?|[Ss]ections?)\s+" + NUM + r"\s*\([^)]*\)\s*(?:and|or)\s+[Cc]lauses?\s+" + NUM + r"\s*\([^)]*\)(?:\s*(?:,|or|and)?\s*\([^)]*\))*\s+of\s+the\s+Act\b"
                     r"|[Cc]lauses?\s+" + NUM + r"\s*\([^)]*\)(?:\s*(?:,|or|and)?\s*\([^)]*\))*\s+of\s+the\s+Act\b"
                     r"|[Cc]lauses?\s+" + NUM + r"\s*\([^)]*\)(?:\s*(?:,|or|and)?\s*\([^)]*\))*(?:\s*(?:,|or|and)\s+[Cc]lauses?\s+" + NUM + r"\s*\([^)]*\)(?:\s*(?:,|or|and)?\s*\([^)]*\))*)+\s+of\s+the\s+Act\b)"),
    "fr": re.compile(r"(?!x)x"),
}
EXT_ENABLING_SUBLIST = {
 "en": re.compile(r"(?<![A-Za-z])(?:subsections?|sections?)\s+(" + NUMLIST +
                  r") of the Act\b"),
 "fr": re.compile(r"(?<![A-Za-z])(?:paragraphes?|articles?)\s+(" + NUMLIST +
                  r") de la Loi\b")}
EXT_ENABLING_SUB = {
    "en": re.compile(r"(?:[Ss]ubsections?|[Ss]ections?)\s+" + NUM + r"\s*\([^)]*\)\s*(?:\s*(?:,|and|or)\s*\([^)]*\)\s*)*of\s+the\s+Act\b"),
    "fr": re.compile(r"[Pp]aragraphes?\s+" + NUM + r"\s*\([^)]*\)\s*(?:\s*(?:,|et|ou|à)\s*\([^)]*\)\s*)*de\s+la\s+Loi\b(?!\s+(?:sur|de|d'))"),
}
# A regulation cited by its number ("section 5 of Ontario Regulation
# 347", "article 5 du Règlement de l'Ontario 48/01"): the target name
# never resolves against the instrument index (which is keyed by
# alias), so it lands in the not-in-index class, as written.
EXT_REGNUM = {
    "en": re.compile(r"(?<![A-Za-z])[Ss]ections?\s+" + NUM + r"\s+of\s+(Ontario\s+Regulation\s+[\d/]+|Regulation\s+[\d/]+)"),
    "fr": re.compile(r"[Aa]rticles?\s+" + NUM + r"\s+du\s+(Règlement\s+de\s+l'Ontario\s+[\d/]+|[Rr]èglement\s+\d+)"),
}
# "section N of that Act" / "article N de cette loi": the instrument
# is named earlier in the text, not in the citation. Recorded as an
# external reference to the name as written; it does not resolve.
EXT_ANAPHORIC = {
    "en": re.compile(r"(?<![A-Za-z])[Ss]ections?\s+" + NUMLIST + r"\s+of\s+(that\s+Act)\b"),
    "fr": re.compile(r"[Aa]rticles?\s+" + NUMLIST + r"\s+de\s+(cette\s+loi|la\s+même\s+loi|l'ancienne\s+loi)\b"),
}
EXT_ANAPHORIC_SUB = {
    "en": re.compile(r"[Ss]ubsections?\s+" + NUM + r"\s*\([^)]*\)\s*(?:\s*(?:,|and|or)\s*\([^)]*\)\s*)*of\s+(that\s+Act)\b"),
    "fr": re.compile(r"[Pp]aragraphes?\s+" + NUM + r"\s*\([^)]*\)\s+(?:(?:et|ou)\s*\([^)]*\)\s+)?de\s+(cette\s+loi|la\s+même\s+loi|l'ancienne\s+loi)\b"),
}
# Subsection-level citations of a regulation by number, and of the
# federal statute book ("paragraphe 122.5 (1) de la loi fédérale").
EXT_REGNUM_SUB = {
    "en": re.compile(r"[Ss]ubsections?\s+" + NUM + r"\s*\([^)]*\)\s+of\s+(Ontario\s+Regulation\s+[\d/]+|Regulation\s+[\d/]+)"),
    "fr": re.compile(r"[Pp]aragraphes?\s+" + NUM + r"\s*\([^)]*\)\s+du\s+(Règlement\s+de\s+l'Ontario\s+[\d/]+|[Rr]èglement\s+\d+)"),
}
# A citation to a provision of a schedule of another Act
# ("subsection 7 (2) of Schedule 9 to the «Building a Strong
# Ontario Together Act (Budget Measures), 2023»").
EXT_SCHED_MARKED = {
    "en": re.compile(r"(?<![A-Za-z])(?:[Ss]ections?|[Ss]ubsections?)\s+" + NUM + r"(?:\s*\([^)]*\))?\s+of\s+Schedule\s+\d+\s+to\s+the\s+«([^»]{3,140})»"),
    "fr": re.compile(r"(?:[Aa]rticles?|[Pp]aragraphes?)\s+" + NUM + r"(?:\s*\([^)]*\))?\s+de\s+l'annexe\s+\d+\s+(?:à\s+la|de\s+la)\s+«([^»]{3,140})»"),
}
# Subsection-level citations naming an Act in plain text (no
# italics): "subsection 350 (3) of the City of Toronto Act, 2006"
# inside the prescribed forms. Mirrors EXT_PLAIN's name shape.
EXT_SUB_PLAIN = {
    "en": re.compile(r"[Ss]ubsections?\s+" + NUM + r"\s*\([^)]*\)\s+of\s+the\s+([A-Z][A-Za-zÀ-ÿ'’\- ]{2,70}?(?:Act|Code|Charter|Constitution|Convention|Treaty))(?=[\s,.;:)»]|$)"),
    "fr": re.compile(r"[Pp]aragraphes?\s+" + NUM + r"\s*\([^)]*\)\s+(?:de\s+la|du|des)\s+([A-ZÀ-Þ][A-Za-zÀ-ÿ'’\- ]{2,70}?(?:Loi|Code|Charte|Constitution))(?=[\s,.;:)»]|$)"),
}
# French enabling citations in clause form: "l'alinéa 2 (1) c)
# de la Loi" and "la disposition 5 du paragraphe 3 (1) de la
# Loi" (the second names the section through its subsection).
EXT_ENABLING_ALINEA = {
    "en": re.compile(r"(?!x)x"),
    "fr": re.compile(r"(?:[Aa]linéas?\s+" + NUM + r"\s*\([^)]*\)\s*(?:\([^)]*\)\s*)?(?:[a-z]\)\s+)?de\s+la\s+Loi\b(?!\s+(?:sur|de|d'))"
                     r"|[Dd]ispositions?\s+[\d.]+\s+(?:du|de\s+la|des)\s+paragraphe\s+" + NUM + r"\s*\([^)]*\)\s+de\s+la\s+Loi\b(?!\s+(?:sur|de|d')))"),
}
EXT_FEDERAL_LIST = {
    "en": re.compile(r"(?<![A-Za-z])(?:[Ss]ections?|[Ss]ubsections?)\s+(" + NUMLIST +
                     r")\s+of\s+the\s+([Ff]ederal\s+(?:Act|regulations))"),
    "fr": re.compile(r"(?:[Aa]rticles?|[Pp]aragraphes?)\s+(" + NUMLIST +
                     r")\s+de\s+la\s+(loi\s+fédérale)\b")}
EXT_REGNUM_LIST = {
    "en": re.compile(r"(?<![A-Za-z])(?:[Ss]ections?|[Ss]ubsections?)\s+(" + NUMLIST +
                     r")\s+of\s+(Ontario\s+Regulation\s+[\d/]+|Regulation\s+[\d/]+)"),
    "fr": re.compile(r"(?:[Aa]rticles?|[Pp]aragraphes?)\s+(" + NUMLIST +
                     r")\s+du\s+(Règlement\s+de\s+l'Ontario\s+[\d/]+|[Rr]èglement\s+\d+)")}
# Citations to an instrument named generically: the grant
# regulation, the predecessor regulation, the former Act. Real
# cross-references to another instrument; recorded external
# under the generic name as written (they cannot resolve).
EXT_GENERIC = {
    "en": re.compile(r"(?<![A-Za-z])(?:[Ss]ections?|[Ss]ubsections?)\s+(" + NUMLIST +
                     r")(?:\s*\([^)]*\))?\s+of\s+the\s+(grant\s+regulation|former\s+Act|predecessor\s+regulation)\b"),
    "fr": re.compile(r"(?:[Aa]rticles?|[Pp]aragraphes?)\s+(" + NUMLIST +
                     r")(?:\s*\([^)]*\))?\s+(?:du|de\s+la|de\s+l')\s*(règlement\s+sur\s+les\s+subventions|règlement\s+antérieur|ancienne\s+loi)\b")}
EXT_FEDERAL = {
    # Model audit F6: the English pattern covered only the
    # section-level form and only lowercase "federal", so
    # "subsection 248 (1) of the Federal Act" fell through to
    # the internal patterns and manufactured internal faults
    # across the tax statutes. Mirror the French coverage.
    "en": re.compile(r"(?<![A-Za-z])(?:[Ss]ections?|[Ss]ubsections?)\s+" + NUM + r"(?:\s*\([^)]*\))?\s+of\s+the\s+([Ff]ederal\s+(?:Act|regulations))"),
    "fr": re.compile(r"(?:[Aa]rticles?|[Pp]aragraphes?)\s+" + NUM + r"(?:\s*\([^)]*\))?\s+de\s+la\s+(loi\s+fédérale)\b"),
}

def extract_refs(rec, lang, name_index, units=None):
    """name_index: {"exact": {normalized name: alias},
                    "tokens": {token tuple: alias}} for one language.
    Returns (internal, external, defrefs) as [site, target] pairs plus
    the raw citation contexts for the precision sample. With
    `units` given, extracts from those (site, text) units instead
    of the instrument's sections: used for the table-reference
    class, which is counted separately and never enters the
    Lean data."""
    internal, external, defrefs, cites = [], [], [], []

    def site_of(s):
        return f"{s['ctx']}:{s['label']}" if s["label"] else "frontmatter"

    if units is None:
        units = [(site_of(s), s["text"]) for s in rec["sections"]]
        if rec.get("frontmatter"):
            units.insert(0, ("frontmatter", rec["frontmatter"]))
        # text of sectionless schedules (forms and the like),
        # sited by its context alone
        for octx, otext in rec.get("orphans") or []:
            units.append((octx, otext))
    for site, text in units:
        if not text:
            continue
        # The French source prints typographic apostrophes
        # (l’annexe, l’ancienne loi); the patterns are written
        # with ASCII apostrophes, so normalize before matching.
        text = text.replace("’", "'")
        # Form templates carry drafting instructions in italics
        # ("«choose section 344 or section 344.1»"): instructions
        # to the form-filler, not citations. Blank them out.
        text = re.sub(r"«\s*(?:choose|choisir)\b[^»]*»", " ", text)
        spans = []
        for pat in (EXT_REGNUM[lang], EXT_ANAPHORIC[lang],
                    EXT_REGNUM_SUB[lang], EXT_ANAPHORIC_SUB[lang],
                    EXT_FEDERAL[lang], EXT_SCHED_MARKED[lang],
                    EXT_FEDERAL_LIST[lang], EXT_REGNUM_LIST[lang],
                    EXT_GENERIC[lang]):
            for m in pat.finditer(text):
                if any(m.start() < b and a < m.end() for a, b in spans):
                    continue  # already claimed by an earlier
                    # pre-pass form (the list forms match the
                    # single-number forms' spans too)
                if pat in (EXT_FEDERAL_LIST[lang], EXT_REGNUM_LIST[lang],
                           EXT_GENERIC[lang]):
                    targets = re.findall(NUM, m.group(1))
                    nm = m.group(m.lastindex)
                else:
                    targets = [m.group(1)]
                    nm = m.group(2)
                for tgt in targets:
                    external.append([site, nm.strip()])
                    cites.append({"site": site, "kind": "external", "target": tgt,
                                  "name": nm.strip(), "resolved": False,
                                  "context": text[max(0, m.start()-90):m.end()+40]})
                spans.append((m.start(), m.end()))
        if rec.get("_isreg"):
            # enabling-Act subsection lists with numbered
            # continuations ("subsection 346 (2), 349 (6) or
            # 353 (3) of the Act"): one external citation per
            # number, claimed before the internal list pass
            enab_list = re.compile(SUBLIST_SPAN[lang].pattern +
                                   (r"(?:\s*(?:,|and|or)\s*\([^)]*\))*\s+of\s+the\s+Act\b" if lang == "en"
                                    else r"(?:\s*(?:,|et|ou)\s*\([^)]*\))*\s+de\s+la\s+Loi\b(?!\s+(?:sur|de|d'))"))
            for m in enab_list.finditer(text):
                nums = re.findall(NUM + r"\s*\(", m.group(0))
                if len(nums) < 2:
                    continue
                enabling = (rec.get("_enabling") or "").strip()
                alias = resolve_name(name_index, enabling) if enabling else None
                for num in nums:
                    external.append([site, alias if alias else enabling])
                    cites.append({"site": site, "kind": "external", "target": num,
                                  "name": enabling, "resolved": bool(alias),
                                  "context": text[max(0, m.start()-90):m.end()+40]})
                spans.append((m.start(), m.end()))
            # longest forms first: a clause + subsection pair
            # contains the subsection-only form's span, and the
            # French disposition form contains its paragraphe
            for pat in (EXT_ENABLING_CLAUSE[lang], EXT_ENABLING_ALINEA[lang],
                        EXT_ENABLING[lang], EXT_ENABLING_SUBLIST[lang],
                        EXT_ENABLING_SUB[lang]):
                for m in pat.finditer(text):
                    if any(m.start() < b and a < m.end() for a, b in spans):
                        continue  # overlaps a span already claimed
                        # by an earlier enabling form (a clause +
                        # subsection pair contains the subsection-
                        # only form's span)
                    enabling = (rec.get("_enabling") or "").strip()
                    alias = resolve_name(name_index, enabling) if enabling else None
                    # one citation per number present: the clause
                    # patterns carry two numbers, and a section
                    # list ("section 344 or 344.1 of the Act") is
                    # one citation per number in the list
                    nums = (re.findall(NUM, m.group(0))
                            if pat is EXT_ENABLING[lang]
                            else [g for g in m.groups() if g])
                    for num in nums:
                        external.append([site, alias if alias else enabling])
                        cites.append({"site": site, "kind": "external", "target": num,
                                      "name": enabling, "resolved": bool(alias),
                                      "context": text[max(0, m.start()-90):m.end()+40]})
                    spans.append((m.start(), m.end()))
        for pat, kind in ((EXT_MARKED[lang], "ext"), (EXT_SUB_MARKED[lang], "ext"),
                          (EXT_PLAIN[lang], "ext"), (EXT_SUB_PLAIN[lang], "ext")):
            for m in pat.finditer(text):
                if any(a <= m.start() < b for a, b in spans):
                    continue
                num, name = m.group(1), m.group(2)
                alias = resolve_name(name_index, name)
                external.append([site, alias if alias else name.strip()])
                cites.append({"site": site, "kind": "external", "target": num,
                              "name": name.strip(), "resolved": bool(alias),
                              "context": text[max(0, m.start()-90):m.end()+40]})
                spans.append((m.start(), m.end()))
        # mask external spans before looking for internal refs
        chars = list(text)
        for a, b in spans:
            for i in range(a, b):
                chars[i] = " "
        masked = "".join(chars)
        # named-schedule citations first: their target context is
        # the named schedule, recorded as "schN:label"
        schedmap = rec.get("schedmap") or {}
        sch_spans = []
        for m in INT_SCHED[lang].finditer(masked):
            tctx = schedmap.get(m.group(2).upper())
            if tctx is None:
                continue
            tgt = f"{tctx}:{m.group(1)}"
            internal.append([site, tgt])
            cites.append({"site": site, "kind": "internal", "target": tgt,
                          "name": "", "resolved": None,
                          "context": text[max(0, m.start()-90):m.end()+40]})
            sch_spans.append((m.start(), m.end()))
        cur_ctx = "body" if site == "frontmatter" else site.split(":", 1)[0]
        for m in INT_SCHED_THIS[lang].finditer(masked):
            tgt = f"{cur_ctx}:{m.group(1)}"
            internal.append([site, tgt])
            cites.append({"site": site, "kind": "internal", "target": tgt,
                          "name": "", "resolved": None,
                          "context": text[max(0, m.start()-90):m.end()+40]})
            sch_spans.append((m.start(), m.end()))
        if sch_spans:
            chars = list(masked)
            for a, b in sch_spans:
                for i in range(a, b):
                    chars[i] = " "
            masked = "".join(chars)
        # list citations: emit one reference per number in the
        # list, then mask the span so the single forms do not
        # recount the head number
        list_spans = []
        for m in SUBLIST_SPAN[lang].finditer(masked):
            nums = re.findall(NUM + r"\s*\(", m.group(0))
            if len(nums) < 2:
                continue
            for num in nums:
                internal.append([site, num])
                cites.append({"site": site, "kind": "internal", "target": num,
                              "name": "", "resolved": None,
                              "context": text[max(0, m.start()-90):m.end()+40]})
            list_spans.append((m.start(), m.end()))
        for m in SECLIST_SPAN[lang].finditer(masked):
            if any(a <= m.start() < b for a, b in list_spans):
                continue
            nums = re.findall(NUM, m.group(0))
            if len(nums) < 2:
                continue
            for num in nums:
                internal.append([site, num])
                cites.append({"site": site, "kind": "internal", "target": num,
                              "name": "", "resolved": None,
                              "context": text[max(0, m.start()-90):m.end()+40]})
            list_spans.append((m.start(), m.end()))
        if list_spans:
            chars = list(masked)
            for a, b in list_spans:
                for i in range(a, b):
                    chars[i] = " "
            masked = "".join(chars)
        for pat in (INT_SUB[lang], INT_BARE[lang], INT_CLAUSE[lang]):
            for m in pat.finditer(masked):
                internal.append([site, m.group(1)])
                cites.append({"site": site, "kind": "internal", "target": m.group(1),
                              "name": "", "resolved": None,
                              "context": text[max(0, m.start()-90):m.end()+40]})
        for m in DEFREF[lang].finditer(text):
            # A definition reference whose own words place the
            # definition in another instrument ("the definition
            # of “investment tax credit” in subsection 127 (9)
            # of the Federal Act", "la définition de «...» au
            # paragraphe 490.011 (1) du «Code criminel»") is not
            # a local definition reference: the term's home is
            # the named instrument, and the local check faulted
            # terms the instrument never undertook to define
            # (handover audit C item 3(d), statute/07t11;
            # close-out fix, Dec 8, 2026). Only the words right
            # after the term, up to the end of the clause, are
            # read, so a local "definition of “X” in subsection
            # 1 (1)" of this same Act is unaffected.
            after = text[m.end():m.end() + 160].split(". (")[0]
            if DEFREF_HOME[lang].search(after):
                continue
            # The anaphoric form of the same rule: "the
            # definition of “X” in subsection 127 (9) of that
            # Act", where the same sentence has already named
            # the home ("an amount that under section 127 of
            # the Federal Act ... for the purposes of the
            # definition of “X” in subsection 127 (9) of that
            # Act", Taxation Act, 2007, s. 96 (13)). The
            # anaphor is only read as external when the anchor
            # with the same section number is present in the
            # text just before; a bare "of that Act" with no
            # anchor stays a local reference.
            am = DEFREF_THAT_ACT[lang].match(after)
            if am:
                before = text[max(0, m.start() - 500):m.start()]
                anchor = DEFREF_ANCHOR[lang].replace("NUM", re.escape(am.group(1)))
                if re.search(anchor, before):
                    continue
            term = " ".join(m.group(1).split()).strip(" ,;")
            defrefs.append([site, term])
            cites.append({"site": site, "kind": "defref", "target": term,
                          "name": "", "resolved": None,
                          "context": text[max(0, m.start()-90):m.end()+40]})
    return internal, external, defrefs, cites

# ---------------- collection ----------------

GROUPS = ("en-statutes", "en-regulations", "fr-statutes", "fr-regulations")

def collect(root):
    src = os.path.join(root, "src-data")
    with open(os.path.join(src, "catalogue.json")) as f:
        cat = json.load(f)
    groups, excluded = {}, []
    name_indexes = {}
    # name index per language from catalogue act names + doc actName
    docs = {}
    for gname in GROUPS:
        lang = gname[:2]
        seen = {}
        for it in cat[gname]["items"]:
            alias = it["alias"]
            code = alias.split("/", 1)[1]
            path = os.path.join(src, "docs", lang, code + ".json")
            if not os.path.exists(path):
                excluded.append([gname, alias, "doc not fetched"])
                continue
            with open(path) as f:
                doc = json.load(f)
            seen[alias] = (it, doc)
        docs[gname] = seen
        idx = name_indexes.setdefault(lang, {"exact": {}, "tokens": {}})
        if "statutes" not in gname:
            # Only statutes are registered as citation targets. A
            # regulation's catalogue "act" field names its enabling
            # Act; registering that name under the regulation's own
            # alias poisons the index (exact-match races and token
            # collisions dropped the Municipal Act, 2001 entirely).
            continue
        tok_seen = {}
        for alias, (it, doc) in seen.items():
            for nm in (it.get("act"), (doc.get("actName") or {}).get(lang),
                       (doc.get("actName") or {}).get("en" if lang == "fr" else "fr"),
                       (doc.get("title") or "").split(",")[0]):
                if not nm:
                    continue
                for kind, key in name_variants(nm):
                    if kind == "exact":
                        idx["exact"].setdefault(key, alias)
                    else:
                        if key in tok_seen and tok_seen[key] != alias:
                            tok_seen[key] = None  # collision: drop
                        else:
                            tok_seen.setdefault(key, alias)
        idx["tokens"] = {k: v for k, v in tok_seen.items() if v}
    all_cites = []
    for gname in GROUPS:
        lang = gname[:2]
        out = []
        for alias in sorted(docs[gname]):
            it, doc = docs[gname][alias]
            rec = parse_doc(doc, lang)
            rec["_isreg"] = "regulations" in gname
            rec["_enabling"] = it.get("act") or ""
            internal, external, defrefs, cites = extract_refs(
                rec, lang, name_indexes[lang])
            for c in cites:
                c["group"] = gname
                c["chapter"] = alias
            all_cites += cites
            # table references: a class of their own, counted and
            # listed separately, never in the Lean data
            t_units = [(s, t) for s, t in rec.get("tableUnits") or []]
            if t_units:
                ti, te, td, _tc = extract_refs(
                    rec, lang, name_indexes[lang], units=t_units)
            else:
                ti, te, td = [], [], []
            rec["_tableRefs"] = {"internal": ti, "external": te,
                                 "defRefs": td}
            title = doc.get("title") or it.get("title") or ""
            out.append({"chapter": alias, "title": " ".join(str(title).split()),
                        "sections": [{"ctx": s["ctx"], "label": s["label"],
                                      "subs": s["subs"]} for s in rec["sections"]],
                        "defs": rec["defs"], "internalRefs": internal,
                        "externalRefs": external, "defRefs": defrefs,
                        "tableRefs": rec["_tableRefs"],
                        "yblocks": rec["yblocks"]})
            print(f"{gname} {alias}: {len(rec['sections'])} sections, "
                  f"{len(internal)} int, {len(external)} ext, {len(defrefs)} defref",
                  file=sys.stderr)
        groups[gname] = out
    with open(os.path.join(src, "citations.json"), "w") as f:
        json.dump(all_cites, f, ensure_ascii=False)
    return groups, excluded

# ---------------- Lean emission (mirrors the federal generator) ----------------

def esc(s):
    return (s.replace("\\", "\\\\").replace('"', '\\"')
             .replace("\n", " ").replace("\r", " "))

def lean_str(s):
    return '"' + esc(s) + '"'

def lean_str_list(xs):
    return "[" + ", ".join(lean_str(x) for x in xs) + "]"

def lean_pairs(xs):
    return "[" + ", ".join(f"({lean_str(a)}, {lean_str(b)})" for a, b in xs) + "]"

CHUNK = 250

def chunked(name, items, render):
    if len(items) <= CHUNK:
        return [], render[0](items)
    lines, names = [], []
    for ci in range(0, len(items), CHUNK):
        nm = f"{name}_{ci // CHUNK}"
        lines.append(f"def {nm} : {render[1]} := {render[0](items[ci:ci + CHUNK])}")
        names.append(nm)
    return lines, " ++ ".join(names)

def lean_triples(xs):
    return "[" + ", ".join("(%s, %s, %d)" % (lean_str(a), lean_str(b), n) for a, b, n in xs) + "]"

ITEM_BUDGET = 2000

def lean_instr(rec, idx, ext_triples, int_triples, defr_triples):
    lines = []
    sec_chunks, cur, cur_items = [], [], 0
    for s in rec["sections"]:
        item = "{ ctx := %s, label := %s, subs := %s }" % (
            lean_str(s["ctx"]), lean_str(s["label"]), lean_str_list(s["subs"]))
        w = 1 + len(s["subs"])
        if cur and cur_items + w > ITEM_BUDGET:
            sec_chunks.append(cur)
            cur, cur_items = [], 0
        cur.append(item)
        cur_items += w
    if cur:
        sec_chunks.append(cur)
    if len(sec_chunks) <= 1:
        sec_expr = "[" + ", ".join(sec_chunks[0] if sec_chunks else []) + "]"
    else:
        names = []
        for ci, ch in enumerate(sec_chunks):
            nm = f"instr_{idx}_sections_{ci}"
            lines.append("def %s : List Section := [%s]" % (nm, ", ".join(ch)))
            names.append(nm)
        sec_expr = " ++ ".join(names)
    trip_type = "List (String × String × Nat)"
    l2, defs_expr = chunked(f"instr_{idx}_defs", rec["defs"],
                            (lambda xs: lean_str_list(xs), "List String"))
    lines += l2
    if not l2:
        defs_expr = lean_str_list(rec["defs"])
    l2, int_expr = chunked(f"instr_{idx}_internalRefs", int_triples,
                           (lambda ys: lean_triples(ys), trip_type))
    lines += l2
    if not l2:
        int_expr = lean_triples(int_triples)
    l2, defr_expr = chunked(f"instr_{idx}_defRefs", defr_triples,
                            (lambda ys: lean_triples(ys), trip_type))
    lines += l2
    if not l2:
        defr_expr = lean_triples(defr_triples)
    l2, ext_expr = chunked(f"instr_{idx}_externalRefs", ext_triples,
                           (lambda ys: lean_triples(ys), trip_type))
    lines += l2
    if not l2:
        ext_expr = lean_triples(ext_triples)
    lines.append("def instr_%d : Instr := { chapter := %s, title := %s, sections := %s, "
                 "defs := %s, internalRefs := %s, externalRefs := %s, defRefs := %s }"
                 % (idx, lean_str(rec["chapter"]), lean_str(rec["title"]),
                    sec_expr, defs_expr, int_expr, ext_expr, defr_expr))
    return "\n".join(lines)

def site_ctx(site):
    # "body:12" -> "body"; "sch1:3" -> "sch1"; front matter is
    # checked against the body, as MODEL R3 states.
    return "body" if site == "frontmatter" else site.split(":", 1)[0]

def target_pair(site, tgt):
    # A target recorded as "schN:label" names its context (a
    # citation that names a schedule); any other target is in
    # the citing section's own context.
    if ":" in tgt:
        c, l = tgt.split(":", 1)
        return (c, l)
    return (site_ctx(site), tgt)

def faults(rec, chpos, nchapters):
    # Internal faults are context-scoped (model audit F5): a bare
    # citation resolves only against sections in the citing
    # section's own context, because schedules restart numbering.
    pairs = {(s["ctx"], s["label"]) for s in rec["sections"]}
    internal = [r for r in rec["internalRefs"]
                if target_pair(r[0], r[1]) not in pairs]
    external = [r for r in rec["externalRefs"] if r[1] not in chpos]
    dset = set(rec["defs"])
    defrefs = [r for r in rec["defRefs"] if r[1] not in dset]
    return internal, external, defrefs

def weight(rec):
    nsubs = sum(len(s["subs"]) for s in rec["sections"])
    nrefs = len(rec["internalRefs"]) + len(rec["externalRefs"]) + len(rec["defRefs"])
    return 30 * len(rec["sections"]) + nsubs + 15 * nrefs + 200

def emit(cache, outdir, excluded):
    groups = cache
    os.makedirs(os.path.join(outdir, "Gen"), exist_ok=True)
    os.makedirs(os.path.join(outdir, "OnLaw"), exist_ok=True)
    os.makedirs(os.path.join(outdir, "results"), exist_ok=True)
    chapters = {}
    for lang in ("en", "fr"):
        ch = []
        for g in (f"{lang}-statutes", f"{lang}-regulations"):
            ch += [r["chapter"] for r in groups[g]]
        chapters[lang] = ch
    with open(os.path.join(outdir, "OnLaw", "Index.lean"), "w") as f:
        f.write("/-! Generated by tools/generate.py from the Ontario e-Laws\n"
                "    instrument index (aliases, by language). Do not edit by hand. -/\n")
        f.write("namespace OnLaw\n\n")
        for lang in ("en", "fr"):
            ch = chapters[lang]
            chunks = [ch[i:i + 400] for i in range(0, len(ch), 400)]
            for ci, chunk in enumerate(chunks):
                f.write(f"def chapters{lang.upper()}Part{ci} : List String :=\n  {lean_str_list(chunk)}\n\n")
            joined = f"chapters{lang.upper()}Part{len(chunks) - 1}"
            for ci in range(len(chunks) - 2, -1, -1):
                joined = f"chapters{lang.upper()}Part{ci} ++ ({joined})"
            f.write(f"def chapters{lang.upper()} : List String :=\n  {joined}\n\n")
        f.write("end OnLaw\n")
    results = {"instruments": {}, "sections": 0, "sectionsByLang": {"en": 0, "fr": 0},
               "subdivisions": 0, "internalRefs": 0, "externalRefs": 0, "defRefs": 0,
               "tableRefs": {"internal": 0, "external": 0, "defRefs": 0,
                             "total": 0},
               "faults": {"internal": 0, "external": 0, "defRefs": 0,
                          "duplicates": 0,
                          "externalBreakdown": {"notInIndex": 0}},
               "excluded": excluded, "yblocksSkipped": 0}
    fault_rows = {"internal": [], "external": [], "defRefs": []}
    table_rows = []
    dup_rows = []
    gid = 0
    shard_files = []
    for gname in GROUPS:
        lang = gname[:2]
        recs = groups[gname]
        results["instruments"][gname] = len(recs)
        chpos = {}
        for pos, c in enumerate(chapters[lang]):
            chpos.setdefault(c, pos)
        shards, cur, curw = [], [], 0
        for rec in recs:
            w = weight(rec)
            if cur and curw + w > 120000:
                shards.append(cur); cur, curw = [], 0
            cur.append(rec); curw += w
        if cur:
            shards.append(cur)
        for si, shard in enumerate(shards, 1):
            name = f"{gname}-{si:02d}"
            lines = [f"-- Generated shard {name} by tools/generate.py. Do not edit by hand.",
                     "import OnLaw.Basic", "import OnLaw.Index", "",
                     "set_option maxRecDepth 8192", "set_option maxHeartbeats 0", "",
                     "namespace OnLaw.Gen", ""]
            for rec in shard:
                gid += 1
                fi, fe, fd = faults(rec, chpos, len(chapters[lang]))
                ext_triples = [(site, tgt, chpos.get(tgt, len(chapters[lang])))
                               for site, tgt in rec["externalRefs"]]
                pairpos = {}
                for pos, s in enumerate(rec["sections"]):
                    pairpos.setdefault((s["ctx"], s["label"]), pos)
                int_triples = [(site, tgt, pairpos.get(target_pair(site, tgt),
                                                       len(rec["sections"])))
                               for site, tgt in rec["internalRefs"]]
                defpos = {}
                for pos, t in enumerate(rec["defs"]):
                    defpos.setdefault(t, pos)
                defr_triples = [(site, term, defpos.get(term, len(rec["defs"])))
                                for site, term in rec["defRefs"]]
                lines.append(lean_instr(rec, gid, ext_triples, int_triples, defr_triples))
                lines.append(f"theorem instr_{gid}_internal : internalFaults instr_{gid} = {lean_pairs(fi)} := by decide")
                lines.append(f"theorem instr_{gid}_external : externalFaults chapters{lang.upper()} instr_{gid} = {lean_pairs(fe)} := by decide")
                lines.append(f"theorem instr_{gid}_defrefs : defRefFaults instr_{gid} = {lean_pairs(fd)} := by decide")
                lines.append("")
                results["sections"] += len(rec["sections"])
                results["sectionsByLang"][lang] += len(rec["sections"])
                results["subdivisions"] += sum(len(s["subs"]) for s in rec["sections"])
                results["internalRefs"] += len(rec["internalRefs"])
                results["externalRefs"] += len(rec["externalRefs"])
                results["defRefs"] += len(rec["defRefs"])
                results["faults"]["internal"] += len(fi)
                results["faults"]["external"] += len(fe)
                results["faults"]["defRefs"] += len(fd)
                results["faults"]["externalBreakdown"]["notInIndex"] += len(fe)
                results["yblocksSkipped"] += rec.get("yblocks", 0)
                tr = rec.get("tableRefs") or {}
                for kind in ("internal", "external", "defRefs"):
                    rows = tr.get(kind) or []
                    results["tableRefs"][kind] += len(rows)
                    results["tableRefs"]["total"] += len(rows)
                    for site, target in rows:
                        table_rows.append([gname, rec["chapter"], site,
                                           kind, target])
                for kind, rows, fl in (("internal", fault_rows["internal"], fi),
                                       ("external", fault_rows["external"], fe),
                                       ("defRefs", fault_rows["defRefs"], fd)):
                    for site, target in fl:
                        rows.append([gname, rec["chapter"], site, target])
                seen, dups = set(), set()
                for s in rec["sections"]:
                    k = (s["ctx"], s["label"])
                    if k in seen and s["label"]:
                        dups.add(k)
                    seen.add(k)
                for ctx, lab in sorted(dups):
                    dup_rows.append([gname, rec["chapter"], f"{ctx}:{lab}"])
                results["faults"]["duplicates"] += len(dups)
            lines.append("end OnLaw.Gen")
            path = os.path.join(outdir, "Gen", name + ".lean")
            with open(path, "w") as f:
                f.write("\n".join(lines) + "\n")
            shard_files.append(path)
    # EN/FR divergences (executable only), paired by alias code
    def code(ch):
        return ch.split("/", 1)[1]
    div_rows = []
    for kind in ("statutes", "regulations"):
        en = {code(r["chapter"]): r for r in groups[f"en-{kind}"]}
        fr = {code(r["chapter"]): r for r in groups[f"fr-{kind}"]}
        for k in sorted(set(en) | set(fr)):
            if k not in en:
                div_rows.append([kind, k, "instrument only in French", "", ""])
                continue
            if k not in fr:
                div_rows.append([kind, k, "instrument only in English", "", ""])
                continue
            a, b = en[k], fr[k]
            sa = {(s["ctx"], s["label"]) for s in a["sections"] if s["label"]}
            sb = {(s["ctx"], s["label"]) for s in b["sections"] if s["label"]}
            for ctx, lab in sorted(sa - sb):
                div_rows.append([kind, k, "section only in English", f"{ctx}:{lab}", ""])
            for ctx, lab in sorted(sb - sa):
                div_rows.append([kind, k, "section only in French", "", f"{ctx}:{lab}"])
            ra = {t for _, t in a["internalRefs"]}
            rb = {t for _, t in b["internalRefs"]}
            for t in sorted(ra - rb):
                div_rows.append([kind, k, "internal ref target only in English", t, ""])
            for t in sorted(rb - ra):
                div_rows.append([kind, k, "internal ref target only in French", "", t])
    results["divergences"] = len(div_rows)
    results["shards"] = len(shard_files)
    with open(os.path.join(outdir, "results", "counts.json"), "w") as f:
        json.dump(results, f, indent=1, ensure_ascii=False)
    for kind, rows in fault_rows.items():
        with open(os.path.join(outdir, "results", f"faults-{kind}.csv"), "w") as f:
            f.write("group,chapter,site,target\n")
            for r in rows:
                f.write(",".join('"%s"' % x.replace('"', '""') for x in r) + "\n")
    with open(os.path.join(outdir, "results", "duplicates.csv"), "w") as f:
        f.write("group,chapter,designation\n")
        for r in dup_rows:
            f.write(",".join('"%s"' % x.replace('"', '""') for x in r) + "\n")
    with open(os.path.join(outdir, "results", "divergences.csv"), "w") as f:
        f.write("kind,chapter,divergence,english,french\n")
        for r in div_rows:
            f.write(",".join('"%s"' % x.replace('"', '""') for x in r) + "\n")
    with open(os.path.join(outdir, "results", "table-refs.csv"), "w") as f:
        f.write("group,chapter,site,kind,target\n")
        for r in table_rows:
            f.write(",".join('"%s"' % x.replace('"', '""') for x in r) + "\n")
    print(json.dumps(results, indent=1, ensure_ascii=False))
    return results

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("mode", choices=["parse", "emit", "all"])
    ap.add_argument("--out", default=".")
    ap.add_argument("--cache", default="src-data/cache.json")
    a = ap.parse_args()
    root = os.path.dirname(os.path.abspath(__file__)) + "/.."
    cache = None
    if a.mode in ("parse", "all"):
        cache, excluded = collect(root)
        with open(os.path.join(root, a.cache), "w") as f:
            json.dump({"groups": cache, "excluded": excluded}, f, ensure_ascii=False)
        print(f"cache written: {a.cache}; excluded: {len(excluded)}", file=sys.stderr)
    if a.mode in ("emit", "all"):
        if cache is None:
            with open(os.path.join(root, a.cache)) as f:
                d = json.load(f)
            cache, excluded = d["groups"], d["excluded"]
        else:
            excluded = excluded
        emit(cache, os.path.join(root, a.out) if a.out != "." else root, excluded)

if __name__ == "__main__":
    main()
