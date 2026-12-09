# Golden corpus

Hand-written expected structure and references for six Ontario
instruments, read block by block from the cached official e-Laws HTML
in `src-data/docs/` and written independently of the generator. Each
file follows the definitions in `MODEL.md`: a section's identity is
its context (body, sch1, ...) plus its label; schedules restart
numbering; table text is excluded; Y-class (not yet in force) blocks
are excluded; a reference belongs to the section that contains it.

Counting rules used throughout, stated once here:

- Subdivisions are the blocks MODEL B2 lists: subsection, paragraph,
  subpara, clause, subclause, definition, defclause (counted as a
  clause), firstdef (counted as a definition), and, under B2 as
  amended Dec 8, 2026, subsubpara, subsubclause, defparagraph, and
  defsubclause (the last two counted as clauses), in plain, `-e`,
  and `-f` forms. The section block itself is not counted. An
  unlabeled `section` block counts as one continuation subdivision
  of the current section (B1), except a trailing empty `section`
  block with no text, which is not a subdivision (coordinator
  ruling, Dec 8, 2026). Classes MODEL does not list (equation,
  equationind1-e, Ssection-e, paranoindt-e, parawtab, parawindt2-e,
  Pnote) are never counted as subdivisions; where one carries text
  with a citation, the citation is still recorded and the case is
  flagged in that file's notes.
- A reference is recorded when the text cites a provision: "section
  N", "subsection N (k)", "article N", "paragraphe N (k)", and the
  same numbers carried by clause/paragraph/subparagraph forms
  ("clause 5 (1) (b)", "la disposition 5 du paragraphe 3 (1)").
  Citations with no section number ("subsection (1)", "clause (b)",
  "du présent article", "under the Act" with no number) are not
  recorded, because MODEL R3's bare forms all carry a section number.
  A reference must carry a provision number (MODEL R2, as amended):
  a bare mention of an instrument by name, with no section or
  subsection number, is not a reference and is not recorded. A
  citation to a Part or a Schedule of another instrument as a whole,
  with no section number, is likewise not recorded (MODEL R3). Every
  number in a list is its own citation, including the head
  ("subsection 2 (1) or 2.1 (1)" records both 2 and 2.1).
- A reference to a schedule as a whole is internal with target
  "sch1" (etc.); a reference to a numbered section of a named
  schedule has target "sch1:1" (etc.).

Correction (Dec 8, 2026, coordinator, at the model audit's
fix cycle): the 12 whole-schedule rows (target "sch1" etc.,
with no section number) were removed from the golden files.
The declared model (MODEL R3) extracts section-level
citations only; a citation to a schedule as a whole is a
declared non-extraction, now stated in MODEL.md and the repo
README limits. The "sch1:1" rows stay: the generator was
taught to extract named-schedule citations in the same cycle.
No other golden row was changed.
- Amendment credits appended to a block's text, `amendments` and
  `footnoteLeft` history blocks, `footnote-e` credit blocks,
  headnotes, and table-of-contents blocks carry no references.

## Reconciliation (Dec 8, 2026)

The generator was fixed after the model audit and MODEL.md was
amended (R2: a reference must carry a provision number; B2:
subsubpara, subsubclause, defparagraph, and defsubclause count as
subdivisions). The six files were reconciled against the raw
official source under the amended MODEL, block by block, without
running the generator. Every removal, addition, and change, with
its reason:

- `en-19o17.json`: 25 references removed, 0 added, 1 section count
  changed (65 references -> 40).
  - Removed, MODEL R2 (bare mention of an instrument by name, no
    provision number): the 17 Acts named in the s.1 definitions
    (Connecting Care Act, 2019; Health Insurance Act; Home Care and
    Community Services Act, 1994; Homemakers and Nurses Services
    Act; Integrated Community Health Services Centres Act, 2023;
    Fixing Long-Term Care Act, 2021; Ontario Drug Benefit Act;
    Charitable Institutions Act; Homes for the Aged and Rest Homes
    Act; Nursing Homes Act; Long-Term Care Homes Act, 2007;
    Independent Health Facilities Act; Medicine Act, 1991;
    Dentistry Act, 1991; Nursing Act, 1991; Veterinarians Act;
    Drug and Pharmacies Regulation Act); Class Proceedings Act,
    1992 at s.5, s.12 (x2), and s.13 ("under the «Class Proceedings
    Act, 1992»"); Limitations Act, 2002 x4 at s.6 ("barred under
    the «Limitations Act, 2002»").
  - Kept under the R2 exception (provision number present in a
    form the generator does not record as external): Building a
    Strong Ontario Together Act (Budget Measures), 2023 x2 at s.6
    ("subsection 7 (2) of Schedule 9 to the «Building a Strong
    Ontario Together Act (Budget Measures), 2023»" and the
    "subsection 7 (4) of Schedule 9" twin). Exact sentences are
    quoted in the file's notes.
  - Generator-only internal rows not added (17 rows): each
    duplicates a citation already recorded once, from a standalone
    "subsection N (k)" sentence (s.1 targets 2 and 2.1, s.4 target
    1, s.5 targets 2 and 2.1, s.6 target 7, s.8 target 7, s.9
    target 1, s.12 target 2, s.13 target 2). The sentences are
    quoted in the file's notes for the coordinator's generator fix.
    List-form citations ("subsection 2 (1) or 2.1 (1)") were
    verified: every number, head included, is recorded exactly
    once.
  - Changed: s.1 subdivisions 91 -> 98 under B2 as amended. Own
    recount: def 18, paragraph 37, clause 4, subclause 14, subpara
    11, subsection 8, subsubclause 4, subsubpara 2. The old count
    plus the newly counted subsubclause (4) and subsubpara (2)
    blocks gives 97; the one residual block, identified by
    elimination, is the paragraph-class block "(b) is not
    prohibited from prescribing a drug that is an opioid product"
    in the definition of "practitioner", immediately after the
    Pnote editorial note inside that definition. Named in the
    file's notes for a coordinator ruling.
- `en-060579.json`: 4 references removed, 1 added, 0 section
  counts changed (69 references -> 66).
  - Removed, MODEL R2: Loan and Trust Corporations Act and Credit
    Unions and Caisses Populaires Act, 2020, at each of s.6 and
    s.26. In those sentences only the Bank Act carries a provision
    number ("within the meaning of section 2 of the «Bank Act»");
    the other two are named with no number. The Bank Act rows stay.
  - Added: s.11 internal target 9, a real citation the first pass
    omitted ("If, after complying with section 9, two tenders
    remain, ...").
  - Kept, by coordinator ruling, as citations the generator still
    misses (13 rows): external City of Toronto Act, 2006 at s.5
    (x1), s.13 (x1), s.22 (x1, "proceeding under Part XIV of the
    Act"), Schedule 2 s.1 (x1), Schedule 3 (x4), Schedule 4 (x5).
    The exact source sentence for each is quoted in the file's
    notes, so the coordinator can fix the generator patterns from
    the quotes. Text inside the sectionless Schedules 3 and 4 stays
    sited by context alone (sch3, sch4), per MODEL R2.
  - Generator-only rows not added (6 rows): each duplicates a
    citation already recorded once, from a standalone "subsection
    N (k)" sentence (s.3 external x2, s.3 internal 22, s.9
    internal 8, s.12 internal 11, Schedule 2 s.1 internal 22).
    Sentences quoted in the file's notes.
- `en-200663.json`: 7 references removed, 0 added, 0 section
  counts changed (25 references -> 18).
  - Removed, MODEL R2: Professional Engineers Act at s.1 ("under
    the «Professional Engineers Act»"); Ontario Regulation 79/15
    at s.1 (a regulation named with no section cited); Regulation
    347 of the Revised Regulations of Ontario, 1990 at s.1 ("the
    same meanings as in Regulation 347 ... made under the Act");
    "that Regulation" at s.1 ("as defined in Part V of that
    Regulation", a Part cited as a whole); Environmental Bill of
    Rights, 1993 x2 at s.7 ("the environmental registry established
    under the «Environmental Bill of Rights, 1993»"); Motorized
    Snow Vehicles Act at s.9 ("within the meaning of the
    «Motorized Snow Vehicles Act»"). The number-carrying
    "section 13 of Ontario Regulation 101/94" row in the same s.1
    clause stays.
  - Generator-only rows not added (5 rows): duplicates of
    citations already recorded once, from standalone "subsection
    N (k)" sentences (s.10 internal 8 x2 and 9 x2; Schedule 1 s.2
    internal 9). Sentences quoted in the file's notes. The
    "sections 8 and 9" list citations in s.10 and s.11 were
    verified: each number is recorded exactly once.
- `en-90f32.json`: 11 references removed, 0 added, 0 section
  counts changed (28 references -> 17).
  - Removed, MODEL R2/R3: the 6 Acts named in the s.1 definitions
    (Fixing Long-Term Care Act, 2021; Homes for Special Care Act;
    Child, Youth and Family Services Act, 2017; District Social
    Services Administration Boards Act; Municipal Affairs Act;
    Ombudsman Act), all "as defined in" / "appointed under" with no
    provision number; Legislation Act, 2006 at s.2.1 and s.12.0.2
    ("Part III (Regulations) of the «Legislation Act, 2006»", a
    Part cited as a whole); Ombudsman Act at s.12.1 ("under the
    «Ombudsman Act»", bare); Restoring Trust, Transparency and
    Accountability Act, 2018 at s.12.10 and s.15 ("Schedule 20 to
    the «Restoring Trust, Transparency and Accountability Act,
    2018»", a schedule cited as a whole, no section number).
  - Generator-only rows not added (2 rows): duplicates of
    citations already recorded once, from standalone "subsection
    N (k)" sentences (s.8 internal 5, from "paragraph 1 of
    subsection 5 (1.1)"; s.12.5 internal 12.9, from "appointed
    under subsection 12.9 (1)"). Sentences quoted in the file's
    notes.
- `fr-160305.json`: 3 references removed, 0 added, 2 section
  counts changed (15 references -> 12).
  - Changed: s.4 subdivisions 9 -> 13 under B2 as amended (own
    recount: paragraph-f 3, subpara-f 5, subsubpara-f 4,
    subsection-f 1; the 4 subsubpara-f blocks were the whole gap).
    S.7 subdivisions 1 -> 0 by coordinator ruling: the trailing
    empty `section` block after s.7 (no label, no text) is not a
    subdivision.
  - Removed, MODEL R2: Loi de 2021 sur le redressement des soins
    de longue durée, Loi sur les hôpitaux publics, and Loi sur les
    hôpitaux privés, all at s.1 ("au sens de la «...»", no
    provision number).
  - Kept under the R2 exception: the s.2 enabling-Act row. The
    citation is in alinéa (clause) form, "l'alinéa 2 (1) c) de la
    Loi", which the generator does not extract; the exact source
    sentence is quoted in the file's notes.
- `fr-90i12.json`: no changes. It already matches under the
  amended MODEL (the earlier whole-schedule correction had
  removed its "l'annexe 1" rows; its 5 references stand).

Net effect on the check: every remaining golden/generator
difference is a row this reconciliation deliberately kept or
declined to add, with the exact source sentence quoted in the
file's notes: the 13 City of Toronto Act, 2006 rows in
en-060579, the 2 Building a Strong Ontario Together Act rows in
en-19o17, the 1 alinéa-form row in fr-160305 (kept rows the
generator misses), and the standalone-"subsection N (k)"
duplicates the generator double-counts (17 in en-19o17, 6 in
en-060579, 5 in en-200663, 2 in en-90f32; not added). Those are
generator fixes for the coordinator, sourced from the quotes in
the files' notes.

## Federal lessons (Dec 8, 2026)

A second pass under the MODEL amendments adopted the same day
(I1/I2 section identity and combined labels, B6 table
references as their own class, T1-T6 block attribution). Every
change below was hand-derived from the raw official HTML in
`src-data/docs/`; the generator was not run.

- `en-060579.json`: 14 references removed, 0 added, 0 section
  counts changed (66 references -> 52), and a `tableRefs`
  array added (10 rows, below).
  - Removed, MODEL R2 (a reference carries a provision number;
    a bare instrument mention is not a reference): the
    body:5 and body:13 external rows from the prescribed
    statement "This sale is governed by the City of Toronto
    Act, 2006 and the Toronto Tax Sales Rules made under that
    Act" (ss.5 (4) para. 5 i and 13 (4) para. 5 i; the Act is
    named with no number). This supersedes the Dec 8
    reconciliation decision that kept those two rows as
    generator-missed citations; the file's notes record the
    supersession. The other two rows at each site stay: s.5 (1)
    and s.13 (1) each cite clause 350 (2) (b) and clause
    350 (2.0.1) (b) of the Act.
  - Removed, MODEL R3 (a Part cited as a whole, with no
    section number, is not recorded): the body:22 external row
    from "proceeding under Part XIV of the Act" (s.22 (3)).
    Consistent with the earlier Part V / Part III removals in
    en-200663 and en-90f32.
  - Removed in Schedule 3 (5 rows) and Schedule 4 (6 rows):
    the "(choose section 344 or section 344.1, as
    appropriate)" rows (2 per schedule; drafting instructions
    inside a form, MODEL T6, not citations), and the bare-name
    rows with no provision number: "by virtue of the City of
    Toronto Act, 2006, the registration..." (1 per schedule),
    the two "in substantial compliance with the City of
    Toronto Act, 2006 and the regulations under that Act" rows
    per schedule, and, in Schedule 4 only, "registration is
    made under the City of Toronto Act, 2006" (para. 3).
  - Kept, verified against the raw text in each schedule: the
    introduction sentence "as required by clause 350 (5) (a)
    [Schedule 4: (b)] and subsection 350 (6) of the Act",
    counted as TWO external citations (clause 350 and
    subsection 350; every number in a list is its own
    citation), and the "by-law under subsection 350 (3) of
    the City of Toronto Act, 2006" row. Each of Schedules 3
    and 4 therefore keeps 3 of its rows (8 -> 3 and 9 -> 3).
    The deed and vesting sentences repeat across ss.3, 5 and
    13 and Schedules 2, 3 and 4; every occurrence was counted
    in place, and no other site changed.
  - Added `tableRefs` (MODEL B6): Schedule 5 is entirely a
    table (a forms table: form number, title, date, purpose).
    Its citations, sited "sch5", are 7 external rows to the
    enabling Act (Form 1 purpose "section 345 of the Act";
    Form 2 purpose "subsection 345 (3) of the Act"; Form 3
    title "Under Section 344 of the Act"; Form 3 purpose
    "subsection 350 (1) of the Act"; Form 4 purpose
    "subsection 350 (2) of the Act"; Form 5 purpose
    "subsection 351 (2) of the Act"; Form 9 purpose
    "subsection 351.1 (2) of the Act") and 3 internal rows
    ("paragraphs 1 and 2 of subsection 5 (3) of this
    Regulation", target 5; "subsection 6 (1) of this
    Regulation", target 6; "paragraphs 1 and 2 of subsection
    13 (3) of this Regulation", target 13). These rows live
    only in `tableRefs`; they do not enter the main
    references array.
- `en-200663.json`: `tableRefs` added, empty. The only real
  table in the instrument is the Table inside s.9 (Column 1
  compliance periods, Column 2 minimum percentages, items 1
  to 4). Hand-read cell by cell, it contains no citation: the
  years, the percentages (10, 11, 13, 15) and the item
  numbers are values, not provision numbers cited as
  references. The array is declared empty so the B6 class is
  exercised for this file. The front contents table is a
  table-of-contents table (B4/B6), not table text.
  References unchanged at 18.
- `en-90f32.json`: the section entry labelled "12.1.1-12.1.6"
  was split into six label-only section entries (12.1.1,
  12.1.2, 12.1.3, 12.1.4, 12.1.5, 12.1.6; context body, 0
  subdivisions, no defined terms), per MODEL I2. The block
  is a repeal stub; its text stays with the first
  designation, 12.1.1. Section entries 30 -> 35; references
  unchanged at 17.
- `en-90e02-pair.json` (new): a combined-label pair record
  for statute/90e02, pair loi/90e02, with empty sections and
  references arrays and a `pairExpectation` whose
  `differing` list is empty. Derivation, by hand from both
  raw documents: section-class blocks were read in order,
  context "body" until the single schedule heading (Schedule
  1, Centre Jules-Léger Consortium) opens sch1 (sections 1
  to 18 in both languages), and every combined or ranged
  label was split into individual designations first
  (MODEL I2): English hyphen ranges ("69-76", "97.-132.",
  "322-326", "257.41 - 257. 43" printed with spaces, dotted
  ranges such as "257.20-257.24" and "314.6-314.10"),
  English comma pairs ("257.26, 257.27"; sch1 "8, 9"),
  French "à" ranges ("322 à 326", "257.20 à 257.24") and
  French "et" pairs ("257.26 et 257.27"; sch1 "8 et 9"), and
  the French hyphen ranges that mirror the English ones. 22
  combined blocks were split in each language. Each
  language's (context, label) identity set has 717 entries,
  and the symmetric difference is empty: unsplit, the two
  consolidations would appear to diverge on nearly every
  combined block, because they print the same repealed
  ranges in different combined forms. Name flag: the
  assignment that commissioned this record called the
  instrument the Environmental Protection Act, but code
  90e02 in the source is the Education Act, R.S.O. 1990,
  c. E.2 (the Environmental Protection Act is 90e19); the
  record uses the doc's own title, "Education Act", and the
  flag is also in the file's notes.
- Reprinted-schedule search (MODEL T4): no new file was
  added. The search covered every English statute in the
  corpus whose schedule heading names a convention, a code,
  or another Act, plus the known code-as-schedule case.
  Checked, with the reason each fails at hand-writable size:
  - Regulated Health Professions Act, 1991 (statute/91r18):
    Schedule 2 is the Health Professions Procedural Code,
    the clean case, reprinted with ordinary section numbers.
    But the instrument has 216 section-class blocks (54 body,
    162 in Schedule 2), well over the roughly 120-section
    hand-writable limit.
  - International Commercial Arbitration Act, 2017
    (statute/17i02b): 41 section-class blocks; Schedule 1
    reprints the New York Convention and Schedule 2 the
    UNCITRAL Model Law. The Model Law's articles are
    `heading3` blocks, not section blocks, so they have no
    identity under MODEL B1, and the Convention's articles
    are paragraphs printed as section blocks whose labels
    restart at 1 for every article.
  - International Electronic Communications Convention Act,
    2017 (statute/17i02c): 57 section-class blocks; same
    structure (articles as `heading3`, their numbered
    paragraphs as section blocks with labels restarting per
    article).
  - International Choice of Court Agreements Convention Act,
    2017 (statute/17i02a): body of 6 sections; the Hague
    Convention in Schedule 1 is printed as headings with
    subsection and paragraph blocks, with no section-class
    blocks at all.
  - Intercountry Adoption Act, 1998 (statute/98i29): the
    schedule reprints the Hague Adoption Convention in the
    same heading-and-paragraph form (no section-class blocks
    in the schedule), and its schedule heading carries no
    designation token after the word SCHEDULE.
  - International Sales Conventions Act (statute/90i10):
    four reprint schedules (CISG and the Limitation
    Conventions); the CISG articles are heading-style, and
    the Limitation schedules' section blocks restart their
    labels per article (Schedule 2's label sequence runs
    1, 2, 3, 1, 2, 3, ...).
  - International Recovery of Child Support and Family
    Maintenance Convention Act, 2023 (statute/23i09): 214
    section-class blocks; too large, and the same article
    structure.
  - Enforcement of Judgments Conventions Act, 1999
    (statute/99e12): the served content has no schedule at
    all (7 sections); nothing is reprinted in the document.
  - Pooled Registered Pension Plans Act, 2015
    (statute/15p09): Schedule 1 lists provisions of the
    federal Act that do not apply; it does not reprint their
    text, so it is not a reprint.
  - Interjurisdictional Support Orders Act, 2002
    (statute/02i13): its schedules are forms, not reprints.
  The gap, recorded: MODEL T4 has no hand-writable Ontario
  example in this corpus. The only reprint whose sections
  carry clean, unique labels under B1 (the Health
  Professions Procedural Code in 91r18) is about twice the
  hand-writable size, and every convention reprint at that
  size prints its articles as headings whose numbered
  paragraphs become section blocks with per-article
  restarting labels, so the reprinted text has no section
  identity under MODEL B1 as written. A golden case for T4
  needs either a coordinator ruling on article identity for
  heading-introduced articles, or a hand-writing effort at
  the 91r18 scale.

## The instruments

- `en-19o17.json` — Opioid Damages and Health Care Costs Recovery
  Act, 2019 (en-statutes, `statute/19o17`). 20 sections, 40
  references (after the Dec 8, 2026 reconciliation below). The English statute for requirement (a): definitions,
  subsections, paragraphs, subparas, clauses, subclauses, and
  Schedule 1 with restarted numbering (its own section 1). Also
  amendment history (footnoteLeft), inline credits, equation blocks,
  subsubclause/subsubpara blocks, a Pnote editorial note.
- `en-90f32.json` — French Language Services Act, R.S.O. 1990,
  c. F.32 (en-statutes, `statute/90f32`). 35 sections, 17
  references (after the Dec 8, 2026 reconciliation below and
  the federal-lessons split of "12.1.1-12.1.6" into six
  entries). The instrument for requirement (d): a full
  not-yet-in-force replacement of s.4 in Y-class blocks (Ysection,
  Ysubsection, Yparagraph, Yheadnote, plus YTOCid/Ytable in the
  contents) and footnoteLeft amendment history after nearly every
  section. Also a preamble (frontmatter), repealed section and
  subsection stubs, and a range-labelled repeal block
  ("12.1.1-12.1.6").
- `en-200663.json` — Ontario Regulation 663/20, Cleaner
  Transportation Fuels (en-regulations, `regulation/200663`,
  enabling Act: Environmental Protection Act). 17 sections, 18
  references (after the Dec 8, 2026 reconciliation below),
  plus a declared `tableRefs` array (empty: the s.9 table
  carries no citation). The English regulation for requirement (b):
  definition-e and defclause-e classes, a schedule with restarted
  numbering (Schedule 1, sections 1 and 2), a real table inside s.9
  (excluded, noted in the file), equation-e / equationind1-e /
  Ssection-e classes MODEL does not list, regulations cited by
  number (Ontario Regulation 79/15, Ontario Regulation 101/94,
  Regulation 347 of the Revised Regulations of Ontario, 1990) and
  one anaphoric "that Regulation".
- `en-060579.json` — Ontario Regulation 579/06, Toronto Tax Sales
  Rules (en-regulations, `regulation/060579`, enabling Act: City of
  Toronto Act, 2006). 32 sections, 52 references (after the
  Dec 8, 2026 reconciliation and federal-lessons passes below),
  plus 10 `tableRefs` rows. Covers
  firstdef-e, partnum-e part headings, five schedules (only
  Schedule 2 has its own sections), a Schedule 5 that is entirely a
  table (excluded from the main references; the provision citations
  that appear only inside it are recorded in `tableRefs`),
  formRepeal-e revocation notices, and many "of the
  Act" citations to the enabling Act.
- `fr-90i12.json` — Loi sur les assignations interprovinciales,
  L.R.O. 1990, chap. I.12 (fr-statutes, `loi/90i12`). 8 sections, 5
  references. The French instrument for requirement (c):
  definitions in s.1 and an ANNEXE 1 schedule (class `schedule`)
  that contains no section blocks. Amendment history in
  footnoteLeft blocks.
- `fr-160305.json` — Règlement de l'Ontario 305/16, Dispositions
  générales (fr-regulations, `reglement/160305`). 7 sections, 12
  references (after the Dec 8, 2026 reconciliation below). A French
  regulation whose subdivision classes use an `-f` suffix
  (definition-f, subsection-f, paragraph-f, clause-f, subpara-f,
  subsubpara-f), and whose every operative citation is "de la Loi"
  to the enabling Act. Also a defref («timbre de fentanyl») and a
  trailing empty `section` block after s.7, not counted as a
  subdivision (coordinator ruling, Dec 8, 2026).

## Block-type coverage

Covered, with the file that covers each:

- section: all six files. In both English regulations the section
  blocks use the plain class `section`; the `-e` suffix appears on
  the subdivision and schedule classes.
- subsection, paragraph, subpara, clause: all six files.
- subclause: en-19o17, en-200663.
- definition: en-19o17, en-90f32, fr-90i12.
- definition-e: en-200663. defclause-e: en-200663. firstdef-e:
  en-060579.
- definition-f, subsection-f, paragraph-f, clause-f, subpara-f,
  subsubpara-f: fr-160305.
- schedule heading, class `schedule` (EN and FR ANNEXE): en-19o17,
  fr-90i12. Schedule heading, class `schedule-e`: en-200663,
  en-060579.
- schedule with restarted section numbering: en-19o17 (sch1),
  en-200663 (sch1), en-060579 (sch2).
- schedule with no sections: fr-90i12 (ANNEXE 1), en-060579
  (Schedules 1, 3, 4).
- table (excluded text): en-200663 (table in s.9), en-060579
  (Schedule 5), plus a contents table in every file.
- amendments / footnoteLeft history: en-19o17, en-90f32, fr-90i12.
  footnote-e credit blocks: en-200663, en-060579.
- Y-class not-yet-in-force blocks: en-90f32.
- unlabeled section continuation (B1): fr-160305 (trailing empty
  section block after s.7; ruled not a subdivision, Dec 8, 2026).
- frontmatter before the first section: en-90f32 (preamble).
- reference kinds: internal (all files), external by italic name
  (all files), external to the enabling Act by "of the Act" /
  "de la Loi" (en-060579, fr-160305, en-200663 by "made under the
  Act" phrases, not separately recorded), external by regulation
  number (en-200663), anaphoric "that Regulation" (en-200663),
  defref (en-19o17, en-90f32, en-200663, fr-160305).

## What could not be covered

- A schedule heading classed `footnote-e` (MODEL B3's old-regulation
  case). None of the six hand-writable instruments chosen has one;
  it was not found at hand-writable size in the regulations
  surveyed for this corpus.
- An anaphoric "section N of that Act" / "article N de cette loi"
  citation (MODEL R6). The set has the regulation twin, "Part V of
  that Regulation" (en-200663), but no numbered "that Act"
  citation.
- `chapter` and `shorttitle` blocks inside the content HTML. In
  these six documents they exist only as separate fields of the
  cached JSON, not as blocks in `content`, so there was nothing to
  read by hand.
- A `section-e` class on a section block itself. Both English
  regulations here open sections with the plain class `section`;
  if `section-e` occurs elsewhere in the corpus, it is not
  exercised by this golden set.
