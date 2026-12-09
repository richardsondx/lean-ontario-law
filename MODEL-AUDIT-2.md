# Model audit 2: the four federal lessons, checked against the Ontario source

Role: model-audit follow-up, Dec 8, 2026. The first audit
(MODEL-AUDIT.md, findings F1-F13) was run against an early
generator. The generator has since been fixed and the corpus
regenerated, a golden corpus exists (`golden/`,
`tools/check-golden.py`), and Richardson ordered the four
federal lessons applied to Ontario, recorded in MODEL.md
(sections I1/I2, B6, T1-T6) and CHARTER.md unit 9.

This audit reads the SOURCE (the cached official e-Laws JSON
at `src-data/docs/{en,fr}/<code>.json`, whose `content` field
is the HTML) behind each of the four items and reports, per
item, whether the generator's current output
(`src-data/cache.json`, `results/`) behaves as MODEL.md
declares. Method: the generator's own modules imported
read-only in audit scripts, independent recomputation from
the cache, and full-corpus text scans where a claim is about
absence. `tools/check-golden.py` was run in full for this
audit: **7/7 PASS, exit 0** (also recorded in
`results/golden-check.txt`).

Headline: all four items HOLD. Two low-severity new findings
(N1, N2), neither of which changes a fault list or a section
count. The first audit's two critical findings (F1, F2) are
confirmed fixed by spot check.

---

## Item 1. Misattributed block references (MODEL T1-T6)

**Verdict: HOLDS** (one low-severity counting caveat at (a),
recorded as new finding N1).

### (a) Not-yet-in-force Y blocks (T2/B5): excluded, counted

Sampled instrument: statute/90f32 (French-Language Services
Act family; cache record: 35 sections, `yblocks: 6`).

- The source document contains 8 blocks whose class starts
  with Y: `YTOCid`, `Ytable`, `Yheadnote` (x2), `Ysection`,
  `Yparagraph` (x2), `Ysubsection`. The Y text is the
  not-yet-in-force replacement s. 4 (regulation-making power
  for bilingual regulations).
- Exclusion holds: running the generator's extraction over
  the Y text alone yields zero extractable references, and
  no reference in the instrument's cache record
  (12 internal, 2 external) traces to Y text. `parse_doc`
  skips any block with a raw Y-prefixed class before all
  other handling.
- Counting caveat (N1): the cache counts 6 Y blocks, not 8.
  The two uncounted blocks (`YTOCid`, `Ytable`) sit inside a
  `<table>` element, and `parse_doc`'s table branch runs
  before the Y test: they are excluded (they contribute no
  sections and no table references either) but never added
  to the Y count. So `results/counts.json`'s corpus total
  `yblocksSkipped: 32840` is a slight undercount of Y blocks
  in the source, by exactly the Y blocks that sit inside
  tables. Exclusion, the part that affects references and
  fault lists, is unaffected.
  (Close-out correction, Dec 8, 2026: the figure 32,840 above
  is stale. The corpus was re-fetched and regenerated after
  this audit, and finding N1 below is fixed in the generator
  (Y blocks inside tables are now counted). The current
  figure is the one in results/counts.json: 38,529 before the
  close-out regeneration; see VERIFICATION.md for the final
  regenerated figure, which supersedes both.)

### (b) Amendment history (T1/B4): excluded

- statute/90f32 source: 89 `footnoteLeft` blocks and 60
  `amendments` blocks; statute/91r18 source: 505
  `footnoteLeft` and 330 `amendments` blocks. Both classes
  are in `SKIP_CLASSES`, and citation credit spans inside
  text are stripped by the block parser's skip-stack, so
  their citations never reach a section's text.
- Confirming case: statute/91r18's Schedule 2 heading itself
  carries `footnoteLeft`/`amendments` classes; the generator
  tests for a schedule heading before skipping (the first
  audit's F4a fix), and the parse produces schedmap
  {1: sch1, 2: sch2} and 222 sections with the Procedural
  Code correctly in sch2 (see (d)).

### (c) Related-provisions blocks (T5): the claimed absence is real

MODEL T5 claims the block type does not exist in e-Laws.
Tested independently:

- Block-class enumeration over a random sample of 400 of the
  5,528 documents found 236 distinct classes; no class name
  contains "related" or "correspond".
- Full-corpus text scan: the English words "related
  provision" occur in 7 documents (en/010048, en/10n15,
  en/12o04, en/19c05, en/90i08, en/90l05, en/90r20) and
  "dispositions correspondantes" in 10 French documents.
  Every occurrence is ordinary running text or editorial
  apparatus, never a block type or heading: for example, in
  fr/90p13 the phrase sits inside a `Pnote` editorial note
  ("maintenus comme ordres donnés en vertu des dispositions
  correspondantes de la «Loi de 1992 sur le code du
  bâtiment»"), a class already excluded under T3/B4.
- No attribution rule is missing. T5 stands as written.

### (d) Schedules reprinting other instruments (T4)

Sampled: statute/91r18 (Schedule 2 is the Health Professions
Procedural Code), loi/02i18 and statute/23i09 (convention
statutes).

- statute/91r18: cache sections are body 61, sch2 161 (the
  Code is in its own context, the F4a defect is gone). Of
  its 302 internal references, 236 are sited in sch2
  (e.g. `sch2:1 -> 95`, `sch2:10 -> 21`) and are checked
  against sch2's pairs only (see Item 4); its 12
  schedule-sited external references are likewise recorded
  from sch2 sites. No Code reference is sited in the body,
  and no body reference is sited in sch2.
- loi/02i18: the reprinted Convention's text has no numbered
  sections of its own in the source, so its references are
  sited by context alone, exactly as MODEL R2/T4 declare:
  147 internal references sited `sch1`, 49 sited `sch2`, 21
  body-sited. They are checked only within the named
  context: 60 of them fault precisely because their target
  label exists only in the body pair set, and the instrument
  carries 210 internal fault rows in
  `results/faults-internal.csv`, almost all Convention
  article numbers. That volume is the first audit's already
  disclosed treaty-article class (convention articles are
  not modelled as sections), not an attribution error: the
  siting and the context scoping both behave as declared.
- statute/23i09: cache sections are body 28, sch1 164 (the
  Convention's articles are modelled as sch1 sections here,
  behind the long schedule heading the F4b fix now honours).
  The instrument records 5 internal and 8 external
  references, all body-sited; the sch1 text produced no
  extracted bare internal citations, so there is no positive
  sch1-sited sample in this instrument, and no leakage in
  either direction.

### (e) Form templates in schedules (T6)

Sampled: regulation/060579, Schedules 3-5 (City of Toronto
tax-sale forms).

- The schedules have no numbered sections; their text is
  sited by context alone in the cache: internal/external
  references sited `sch3` (3), `sch4` (3), and the sch5
  references are table-class (Item 3). This matches R2's
  "sited by its context alone, never merged into the front
  matter".
- The «choose» drafting instructions produce no citations:
  the source's two «choose section 344 or section 344.1, as
  appropriate» instructions (in the sch3 and sch4 forms)
  yield no reference anywhere in the instrument's cache
  record; no main reference in regulation/060579 has target
  344 or 344.1. The extractor blanks «choose …» /
  «choisir …» spans before pattern matching.
- The sch3/sch4 references that do exist are operative form
  text, not instructions: each schedule cites s. 350 of the
  City of Toronto Act, 2006 (resolved to statute/06c11) from
  the form's preamble ("as required by clause 350 (5) (a)
  and subsection 350 (6) of the Act…", per
  `src-data/citations.json` contexts). Correctly recorded as
  the host schedule's own external references.

---

## Item 2. Combined labels split in both languages (MODEL I2)

**Verdict: HOLDS.**

Sampled pair: statute/90e02 (EN) vs loi/90e02 (FR), the
Education Act, the instrument the golden pair record
(`golden/en-90e02-pair.json`) covers.

- Section identity sets recomputed from the cache: EN 717
  (context, label) pairs, FR 717 pairs, symmetric difference
  **empty**. (Each cache record lists 719 sections; the two
  extra entries per language are the source's duplicated
  ss. 257.30/257.31 in-force block plus repeal stub, which
  the golden notes record; identity is a set, so they do not
  affect the comparison.)
- The split forms are all present as individual designations
  in both languages: 97 and 132 (EN range printed "97.-132.",
  FR "97-132"), 257.41 and 257.43 (EN "257.41 - 257. 43",
  FR "257.41 à 257.43"), 257.26 and 257.27 (EN comma pair,
  FR "et" pair). No raw combined label survives as a section
  label in either record. The golden pair check, whose
  hand-derived expectation is `differing: []`, passes.
- `results/divergences.csv` contains 20 rows for 90e02, and
  every one is of kind "internal ref target only in
  English": a reference-target comparison, not a section
  identity row. No 90e02 divergence row is caused by a
  combined label.
- The non-range guard holds: in regulation/030170 the
  hyphenated single designations "3-1.1" and "15.1-1" are
  present in the cache as single section labels, and the
  generator's `expand_label` returns None for both (their
  dotted prefixes differ), while `expand_label("97-132")`
  returns the 36 individual designations. A hyphenated
  designation in a hyphenated numbering scheme is not split.

---

## Item 3. Table references classed separately (MODEL B6)

**Verdict: HOLDS.**

- Corpus counts, quoted from `results/counts.json`:
  `tableRefs` total **18,687** = internal 17,165 + external
  1,445 + defRefs 77. `results/table-refs.csv` exists and
  holds exactly 18,687 data rows (18,688 lines with the
  header), and a kind count of the CSV reproduces the same
  three numbers exactly.
- Spot check, regulation/900950 (the set-fine regulation):
  its cache record's main reference lists are internalRefs
  **[]**, defRefs **[]**, and externalRefs a single body
  reference (`body:4.4 -> statute/90p33`). Its table
  citations sit entirely in the table class: 8,148 internal
  + 3 external = **8,151 rows** in table-refs.csv, all sited
  `sch1`. No set-fine table citation appears in the main
  lists; the first audit's 8,885 table-driven internal
  faults for this instrument are gone (it contributes no
  rows to `results/faults-internal.csv` from table text).
- Golden expectations, from the full `tools/check-golden.py`
  run for this audit (7/7 PASS): regulation/060579 declares
  10 table references, all sited `sch5` (7 external, 3
  internal), and the generator reproduces them exactly;
  regulation/200663 declares 0 table references, the
  generator produces 0, and table-refs.csv contains no row
  for regulation/200663.

---

## Item 4. Section identity is the (context, label) pair (MODEL I1)

**Verdict: HOLDS**, in the generator, in the results files,
and in the Lean check.

- Sampled: regulation/900909 (five schedules, numbering
  restarting in each: body 169, sch1 21, sch2 23, sch3 21,
  sch4 19, sch5 4 sections) and statute/19o17.
- Schedule-to-body direction: 24 of regulation/900909's
  internal references are schedule-sited citations whose
  target label exists in the body but not in the citing
  schedule, and every one is recorded as a fault (they are
  among the instrument's 59 rows in
  `results/faults-internal.csv`): e.g. `sch1:1 -> 22`,
  `sch1:3 -> 22.2`, `sch2:1 -> 42`. Under the first audit's
  flat check (F5) all 24 would have passed silently.
- Body-to-schedule direction: statute/91r18's body s. 36 and
  s. 37 cite ss. 85.1, 85.2, 75 and 87, labels that exist
  only in sch2; all are fault rows in faults-internal.csv
  (the instrument has 27 rows, these first among them). A
  corpus-wide recomputation finds 150 such body-sited
  cross-context faults, so the scoping is symmetric, not
  schedule-only.
- statute/19o17 itself is a weak sample for this item: its
  Schedule 1 holds a single section and the instrument has
  no cross-context citation in either direction (0 internal
  fault rows), so it neither confirms nor contradicts; the
  evidence above comes from 900909 and 91r18.
- Named-schedule citations ("section 5 of Schedule 2") are
  recorded with an explicit `schN:label` target and checked
  against that context, per MODEL R3.
- Lean: **yes**, `OnLaw/Basic.lean`'s `internalFaults`
  implements the pair comparison. It builds `sectionIds`
  (the list of (ctx, label) pairs), resolves each reference
  through `targetPair` (an explicit `schN:label` target
  names its context; any other target takes the citing
  site's context), and faults the reference unless the list
  position it carries holds exactly that pair. The
  generator's `faults()` mirrors the same pair logic, so the
  CSV fault lists and the proved Lean lists agree in kind.

---

## Disposition spot-checks: first audit's critical findings

### F1 (French `-f` classes): FIXED

reglement/160305 now records 7 sections and 40 subdivisions,
with subdivision kind counts identical to its English twin
regulation/160305 (p 11, cl 9, ss 8, sp 5, ssp 4, def 3 in
both), and 3 defined terms in each language (FR:
"établissement", "foyer de soins de longue durée",
"hôpital"). The source's `definition-f`, `subsection-f`,
`paragraph-f` and kin are parsed; the golden case
fr-160305 passes. The first audit's baseline for French
regulations (871 subdivisions and 31 defined terms across
the whole group) no longer describes the corpus:
`results/counts.json` now reports 778,742 subdivisions
corpus-wide.

### F2 (block merging on unclosed citation spans): FIXED

regulation/900854 EN now records **335 sections** in the
cache, against the 14 of 327 the first audit measured. The
parser now closes a block on every `</p>` regardless of skip
state and tracks skipped subtrees by tag stack; the
"vehicle" definition / s. 1.1 merge the first audit traced
no longer occurs.

---

## New findings

- **N1 (low, counts only).** Y blocks inside `<table>`
  elements are excluded but not counted in `yblocks`
  (Item 1a: statute/90f32 has 8 source Y blocks, 6 counted).
  `yblocksSkipped: 32840` in results/counts.json therefore
  slightly undercounts Y blocks corpus-wide. (Superseded:
  see the close-out correction at item 1(a) above; N1 is
  fixed and the current counts.json figure governs.) No reference,
  section, or fault list is affected, because the table
  branch excludes the blocks before any extraction.
- **N2 (low, documentation only).** The module docstring at
  the top of `tools/generate.py` still describes
  `internalFaults` as checking "a section label of the same
  instrument (flat label list, document order)". The code
  (generator `faults()` and `target_pair`) and
  `OnLaw/Basic.lean` both implement the (context, label)
  pair check. The stale sentence contradicts MODEL I1/R3
  and should be corrected so a future reader does not
  reintroduce the flat check on its authority.

No other new misread class was found in the sampled
material. The loi/02i18 fault volume under Item 1d is the
first audit's disclosed treaty-article class, not a new
finding.

## Bottom line

All four federal lessons behave as MODEL.md declares against
the Ontario source: T1-T6 HOLDS, I2 HOLDS, B6 HOLDS, I1
HOLDS (including in `OnLaw/Basic.lean`). Golden corpus 7/7
PASS on a fresh full run. F1 and F2 are fixed. The only open
items from this audit are N1 (a Y-block undercount that
touches no fault list) and N2 (a stale docstring), both low
severity.
