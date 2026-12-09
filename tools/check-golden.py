#!/usr/bin/env python3
"""Golden corpus check: the generator must reproduce, exactly,
the hand-written expected structure and references in golden/.

The golden files were written by hand from the raw official
source by an agent who is not the generator's author (see
golden/README.md). This check runs the generator's own parse
and extraction on the same cached documents and diffs the two.
Run it on every generator change:

    python3 tools/check-golden.py

Exit code 0 means every golden case matches exactly. Any diff
is printed in full; a failing golden case blocks completion
under the CHARTER's hard gate until the generator is fixed or
the golden file is corrected with the reason recorded.
"""
import glob
import importlib.util
import json
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
spec = importlib.util.spec_from_file_location(
    "generate", os.path.join(ROOT, "tools", "generate.py"))
gen = importlib.util.module_from_spec(spec)
spec.loader.exec_module(gen)


def generator_view(group, alias):
    """Rebuild what the generator produces for one instrument,
    using the same name index construction as a full run."""
    src = os.path.join(ROOT, "src-data")
    with open(os.path.join(src, "catalogue.json")) as f:
        cat = json.load(f)
    # name indexes, statutes only, as in generate.collect
    indexes = {}
    docs = {}
    for gname, items in cat.items():
        lang = gname[:2]
        seen = {}
        for it in items["items"]:
            code = it["alias"].split("/", 1)[1]
            path = os.path.join(src, "docs", lang, code + ".json")
            if os.path.exists(path):
                with open(path) as f:
                    seen[it["alias"]] = (it, json.load(f))
        docs[gname] = seen
        if "statutes" not in gname:
            continue
        idx = indexes.setdefault(lang, {"exact": {}, "tokens": {}})
        tok_seen = {}
        for a, (it, doc) in seen.items():
            for nm in (it.get("act"), (doc.get("actName") or {}).get(lang),
                       (doc.get("actName") or {}).get(
                           "en" if lang == "fr" else "fr"),
                       (doc.get("title") or "").split(",")[0]):
                if not nm:
                    continue
                for kind, key in gen.name_variants(nm):
                    if kind == "exact":
                        idx["exact"].setdefault(key, a)
                    else:
                        if key in tok_seen and tok_seen[key] != a:
                            tok_seen[key] = None
                        else:
                            tok_seen.setdefault(key, a)
        idx["tokens"] = {k: v for k, v in tok_seen.items() if v}
    lang = group[:2]
    it, doc = docs[group][alias]
    rec = gen.parse_doc(doc, lang)
    rec["_isreg"] = "regulations" in group
    rec["_enabling"] = it.get("act") or ""
    internal, external, defrefs, cites = gen.extract_refs(
        rec, lang, indexes[lang])
    sections = []
    for s in rec["sections"]:
        sections.append({
            "context": s["ctx"], "label": s["label"],
            "subdivisions": len(s["subs"]),
            "definedTerms": sorted(sub[4:] for sub in s["subs"]
                                   if sub.startswith("def:") and sub[4:])})
    refs = []
    for c in cites:
        r = {"site": c["site"], "kind": c["kind"]}
        if c["kind"] == "internal":
            r["target"] = c["target"]
        elif c["kind"] == "external":
            r["name"] = c["name"]
        else:
            r["term"] = c["target"]
        refs.append(r)
    # table references (separate class): rows of (site, kind,
    # target-or-name), compared only when the golden file
    # declares a "tableRefs" expectation
    trefs = []
    t_units = [(s, t) for s, t in rec.get("tableUnits") or []]
    if t_units:
        _ti, _te, _td, tcites = gen.extract_refs(
            rec, lang, indexes[lang], units=t_units)
        for c in tcites:
            r = {"site": c["site"], "kind": c["kind"]}
            if c["kind"] == "internal":
                r["target"] = c["target"]
            elif c["kind"] == "external":
                r["name"] = c["name"]
            else:
                r["term"] = c["target"]
            trefs.append(r)
    return sections, refs, trefs


def main():
    files = sorted(glob.glob(os.path.join(ROOT, "golden", "*.json")))
    if not files:
        print("no golden files found")
        return 1
    failures = 0
    for path in files:
        with open(path) as f:
            want = json.load(f)
        got_sections, got_refs, got_trefs = generator_view(want["group"], want["alias"])
        want_sections = [{
            "context": s["context"], "label": s["label"],
            "subdivisions": s["subdivisions"],
            "definedTerms": sorted(s.get("definedTerms", []))}
            for s in want["sections"]]
        problems = []
        pair_only = ("pairExpectation" in want and not want["sections"]
                     and not want["references"])
        if not pair_only and got_sections != want_sections:
            problems.append(
                f"sections differ: golden {len(want_sections)}, "
                f"generator {len(got_sections)}")
            for i, (a, b) in enumerate(zip(want_sections, got_sections)):
                if a != b:
                    problems.append(f"  first diff at {i}: golden {a} "
                                    f"vs generator {b}")
                    break
        # References are compared as a multiset: the generator
        # extracts in pattern passes, so its order within a
        # section is not the text order the golden files use.
        from collections import Counter
        def rkey(r):
            return (r["site"], r["kind"],
                    r.get("target") or r.get("name") or r.get("term"))
        wc, gc = Counter(map(rkey, want["references"])), Counter(map(rkey, got_refs))
        if not pair_only and wc != gc:
            problems.append(
                f"references differ: golden {len(want['references'])}, "
                f"generator {len(got_refs)}")
            for k in sorted((wc - gc).elements())[:6]:
                problems.append(f"  only golden: {k}")
            for k in sorted((gc - wc).elements())[:6]:
                problems.append(f"  only generator: {k}")
        if "tableRefs" in want:
            wt, gt = Counter(map(rkey, want["tableRefs"])), Counter(map(rkey, got_trefs))
            if wt != gt:
                problems.append(
                    f"table references differ: golden {len(want['tableRefs'])}, "
                    f"generator {len(got_trefs)}")
                for k in sorted((wt - gt).elements())[:6]:
                    problems.append(f"  only golden (table): {k}")
                for k in sorted((gt - wt).elements())[:6]:
                    problems.append(f"  only generator (table): {k}")
        if "pairExpectation" in want:
            pe = want["pairExpectation"]
            osec, _orefs, _ot = generator_view(pe["group"], pe["alias"])
            mine = {f"{s['context']}:{s['label']}" for s in got_sections}
            theirs = {f"{s['context']}:{s['label']}" for s in osec}
            differing = sorted(mine ^ theirs)
            if differing != sorted(pe["differing"]):
                problems.append(
                    f"pair divergence differs: expected {len(pe['differing'])}, "
                    f"generator {len(differing)}")
                for k in differing[:8]:
                    problems.append(f"  differing: {k}")
        if problems:
            failures += 1
            print(f"FAIL {os.path.basename(path)} ({want['alias']})")
            for p in problems:
                print(" ", p)
        else:
            print(f"PASS {os.path.basename(path)} ({want['alias']}): "
                  f"{len(want_sections)} sections, "
                  f"{len(want['references'])} references")
    print(f"golden: {len(files) - failures}/{len(files)} pass")

    # Scoped cases for the reader-feedback fix classes
    # (golden/fix-classes/, Dec 9, 2026): each file asserts the
    # generator's records at named sites, not whole instruments.
    # "Complete for the citing section" files compare the full
    # reference multiset at their sites; "Scoped" files require
    # their records as a sub-multiset plus the negative
    # assertions stated in their notes (encoded below, by file).
    from collections import Counter
    def rkey(r):
        return (r["site"], r["kind"],
                r.get("target") or r.get("name") or r.get("term"))
    # Negative assertions from the case notes: internal records
    # that must NOT appear at the site (they are the misreads
    # the fix classes remove).
    FORBIDDEN = {
        "class2-lead-in-grant-regulation-en-150196-s3.json":
            {("body:3", "internal", "34")},
        "class2-lead-in-grant-regulation-en-160216-s3.json":
            {("body:3", "internal", "34")},
        "class3-defined-name-ade-regulation-en-150196-s1.json":
            {("body:1", "internal", t)
             for t in ("7", "8", "10", "13", "14", "17")},
    }
    scoped_files = sorted(glob.glob(
        os.path.join(ROOT, "golden", "fix-classes", "*.json")))
    scoped_failures = 0
    for path in scoped_files:
        with open(path) as f:
            want = json.load(f)
        got_sections, got_refs, _t = generator_view(want["group"], want["alias"])
        problems = []
        for ws in want.get("sections") or []:
            gs = [s for s in got_sections
                  if s["context"] == ws["context"] and s["label"] == ws["label"]]
            if not gs:
                problems.append(f"section {ws['context']}:{ws['label']} missing")
                continue
            g = gs[0]
            if (g["subdivisions"] != ws["subdivisions"]
                    or g["definedTerms"] != sorted(ws.get("definedTerms", []))):
                problems.append(
                    f"section {ws['context']}:{ws['label']} differs: golden "
                    f"{ws['subdivisions']} subdivs {sorted(ws.get('definedTerms', []))} "
                    f"vs generator {g['subdivisions']} {g['definedTerms']}")
        sites = {r["site"] for r in want["references"]}
        got_at = [r for r in got_refs if r["site"] in sites]
        # Cross-context targets (fix class 5): the golden file
        # spells a target in another context explicitly
        # ("body:218"); the generator records the bare label
        # and resolves it across contexts under MODEL R3 as
        # restated. Normalize the generator's records to the
        # explicit spelling when the fallback resolution in
        # tools/generate.py (resolve_pair) lands in another
        # context, as the case file's notes direct.
        sec_dicts = [{"ctx": s["context"], "label": s["label"]}
                     for s in got_sections]
        for r in got_at:
            if r["kind"] == "internal" and ":" not in r["target"]:
                rp = gen.resolve_pair(sec_dicts, r["site"], r["target"])
                sctx = ("body" if r["site"] == "frontmatter"
                        else r["site"].split(":", 1)[0])
                if rp is not None and rp[0] != sctx:
                    r["target"] = f"{rp[0]}:{rp[1]}"
        wc = Counter(map(rkey, want["references"]))
        gc = Counter(map(rkey, got_at))
        if want.get("scope", "").startswith("Complete"):
            if wc != gc:
                problems.append(
                    f"references at {sorted(sites)} differ: golden "
                    f"{sum(wc.values())}, generator {sum(gc.values())}")
                for k in sorted((wc - gc).elements())[:8]:
                    problems.append(f"  only golden: {k}")
                for k in sorted((gc - wc).elements())[:8]:
                    problems.append(f"  only generator: {k}")
        else:
            missing = wc - gc
            if missing:
                problems.append("scoped records missing from generator output")
                for k in sorted(missing.elements())[:8]:
                    problems.append(f"  missing: {k}")
            for k in FORBIDDEN.get(os.path.basename(path), set()):
                if gc.get(k):
                    problems.append(f"  forbidden record present: {k} x{gc[k]}")
        if "faultExpectation" in want:
            sec_dicts = [{"ctx": s["context"], "label": s["label"]}
                         for s in got_sections]
            for r in want["references"]:
                if r["kind"] == "internal":
                    rp = gen.resolve_pair(sec_dicts, r["site"], r["target"])
                    if rp is not None:
                        problems.append(
                            f"fault expectation broken: {r} resolves to {rp}")
        if problems:
            scoped_failures += 1
            print(f"FAIL fix-classes/{os.path.basename(path)} ({want['alias']})")
            for p in problems:
                print(" ", p)
        else:
            print(f"PASS fix-classes/{os.path.basename(path)} ({want['alias']}): "
                  f"{len(want['references'])} scoped references")
    print(f"fix-classes: {len(scoped_files) - scoped_failures}/"
          f"{len(scoped_files)} pass")
    return 1 if (failures or scoped_failures) else 0


if __name__ == "__main__":
    sys.exit(main())
