# Model audit: Lean Ontario Law

Role: model auditor, separate from the verifier. The verifier
recounts from the generator's model; this audit hunts for ways
the model itself misreads the law, by sampling anomalies in the
raw e-Laws source (`src-data/docs/{en,fr}/*.json`) and comparing
what the source shows against what the generator produced
(`src-data/cache.json`, `results/`, `Gen/*.lean`).

Method: largest fault clusters first, then strangest labels and
block classes (a full enumeration of `<p>` classes across all
5,528 cached documents), then most-faulted blocks read in the
raw HTML, structural spot checks of section sequences against
the raw source, and a bilingual-asymmetry sample. Where a
magnitude is quoted from a sample rather than the full corpus,
the sample is named.

Headline result: two critical defects, neither in the classes
already disclosed in MODEL.md / README. The French half of the
regulation corpus is parsed with the wrong class table, and the
HTML block parser silently merges blocks whenever a citation
span straddles a paragraph end, which is the normal English
e-Laws credit format. Several headline numbers in
`results/counts.json` (sections, subdivisions, defRef faults,
divergences) are materially affected.

---

## Critical findings

### F1. French `-f` block classes are never recognised: French regulations lose their subdivisions, their definitions, and their skip rules

- Class of material: every French regulation whose HTML uses
  the `-f` class suffix (1,461 of 1,587 fr-regulations
  documents), plus 74 French statute documents.
- Evidence: `base_class()` in `tools/generate.py` strips only a
  trailing `-e`. French regulations class their blocks
  `subsection-f`, `paragraph-f`, `clause-f`, `definition-f`,
  `firstdef-f`, `headnote-f`, `TOCid-f`, `footnote-f`, and so
  on (516,606 `-f` blocks in fr-regulations alone). None of
  these match `SUB_KINDS`, `SKIP_CLASSES`, or the `footnote`
  schedule-heading rule after `base_class`, so each falls into
  the "running text" branch. Measured from `src-data/cache.json`:
  - fr-regulations record 871 subdivisions in total, against
    186,231 for en-regulations.
  - fr-regulations record 31 defined terms in total, against
    12,131 for en-regulations; 1,579 of 1,587 French
    regulations record zero definitions.
  - 771 of the 1,802 defRef faults are fr-regulations faults,
    and they are largely false: in reglement/900909, 17 of its
    25 faulted terms (for example "actif à long terme",
    "passif de solvabilité") are in fact defined in the raw
    document's `definition-f` blocks.
  - `TOCid-f` (15,194 blocks, 407 documents) and `headnote-f`
    (19,942 blocks, 1,322 documents) are not skipped, so French
    tables of contents and editorial headnotes are parsed as
    law text and mined for references. `footnote-f` schedule
    headings are not honoured (MODEL B3 covers only
    `footnote-e`), so some French schedule switches are missed
    entirely.
  - French statutes are mostly unsuffixed and parse normally,
    but 74 statute documents use `-f` classes (4,901 blocks);
    loi/05a11 (Accessibility for Ontarians with Disabilities
    Act, French) records 0 definitions and 0 subdivisions
    despite 10 `definition-f` blocks in the raw source.
- Severity: changes counts (the 556,530 subdivision total and
  the defined-term lists) and fault lists (defRef faults
  overstated by roughly the fr-regulations share; some
  internal/external faults from TOC and headnote text; some
  divergence rows from missed French schedule switches).
- Disposition: fix the generator (strip `-f` exactly as `-e`
  is stripped, in `base_class` and in the Y-prefix and
  footnote tests), regenerate, and re-run verification. This
  is a generator defect, not a disclosure item.

### F2. Unclosed citation spans desync the block parser: blocks merge and sections silently vanish (English side)

- Class of material: any block whose amendment-credit span is
  not closed before the paragraph ends. English e-Laws HTML
  routinely emits `<span class="citation">…</p></span>` (the
  span straddles the paragraph boundary); French HTML largely
  does not.
- Evidence: `BlockParser.handle_endtag` treats a `</p>`
  arriving while `cur["skip"] > 0` as a skip decrement instead
  of a block close. The block stays open, the next `<p>` is
  swallowed into it, and the merged block keeps the first
  block's classes. Traced live on regulation/900854 EN: the
  `definition-e` block for "vehicle" ends with an unclosed
  citation span; its `</p>` is consumed, and the following
  `section` block (s. 1.1) is merged into the definition and
  lost as a section. Measured by instrumenting the generator's
  own parser on a 24-instrument sample across all four groups:
  - 11,443 swallowed `</p>` out of 86,616 blocks (13 percent
    of blocks merged away); per large English statute:
    730 (statute/90i02), 1,730 (statute/90c40), 1,465
    (statute/07t11), 2,477 (statute/01m25). French documents:
    0 to 27 each.
  - 399 of 8,227 section blocks in the sample never became
    sections (4.9 percent), concentrated where the credit
    format is densest: regulation/900854 EN keeps 14 of 327
    sections; regulation/910213 (Construction Projects) EN
    keeps 88 of 460 (French: 441 of 460); regulation/900909 EN
    keeps 219 of 248; statute/91r18 EN loses 13;
    statute/01m25 loses 8.
  - Collateral damage beyond lost sections: a definition block
    merged into its predecessor never registers its term (so
    EN defRef faults are also inflated by this mechanism); a
    schedule heading merged away loses the schedule switch
    (compounds F4, e.g. regulation/900624's piled-up schedule
    contexts); a block merged into an `amendments` /
    `footnoteLeft` block is then skipped wholesale, deleting
    its text and references entirely.
  - A regex scan for the trigger pattern (citation span whose
    `</span>` follows the next `</p>`) finds roughly 190,000
    candidate spans in English documents against roughly
    2,800 in French, consistent with the parser measurements.
- Severity: changes counts (sections 120,186 is understated,
  subdivisions and defs likewise) and all three fault lists
  (lost sections manufacture internal faults; merged text
  misattributes reference sites) and divergences (English
  section losses appear as French-only sections, see F4/F9).
- Disposition: fix the generator (a `</p>` must always close
  the current block; track skipped subtrees by tag stack, not
  by a bare counter), regenerate, and re-run verification.
  Generator defect, not a disclosure item.

---

## High findings

### F3. External references are never checked at section level, although the README says they are

- Class of material: all 50,210 external references.
- Evidence: `extract_refs` discards the cited section number
  for external citations; the Lean `externalRefs` triples carry
  only (site, instrument alias or name, index position).
  `externalFaults` in `OnLaw/Basic.lean` therefore tests only
  that the named instrument is in the Ontario index. README
  "Results", item 2, claims the external check covers
  references "whose target section is not in that instrument".
  No such check exists. Concrete instance: statute/00c43 s. 6
  cites "Section 252 of the «Municipal Act, 2001»". The
  Municipal Act, 2001 consolidation has no s. 252 (its labels
  run …250, 253, 254…; the raw source contains no s. 252
  block). The corpus records this citation as resolved and
  fault-free.
- Severity: fault lists only (external faults, 6,934, are
  understated by an unknown amount; every resolved external
  citation is unchecked at the level the reader cares about).
  Counts unaffected.
- Disposition: correct the README claim immediately. If the
  section-level check is wanted, fix the generator to carry
  the cited number through and check it against the target
  instrument's labels.

### F4. Schedule-context assignment fails four distinct ways; thousands of divergence rows and most "duplicates" trace to these

- (a) Heading carrying skip classes. `parse_doc` tests
  `SKIP_CLASSES` before the schedule-heading test, so a
  schedule heading classed as amendment history is skipped.
  statute/91r18 EN: the heading block "schedule 2 HEALTH
  PROFESSIONS PROCEDURAL CODE" carries classes
  `footnoteLeft amendments collapsed`. No switch occurs; the
  entire Health Professions Procedural Code (about 160
  sections) is filed under sch1 in English but sch2 in French:
  158 English-only and 161 French-only divergence rows from
  one heading, and every Procedural Code reference carries the
  wrong context in English. MODEL B3 honours only `footnote-e`
  headings; this variant is not covered.
- (b) The 90-character gate. A schedule heading of 90 or more
  characters never switches. Corpus scan: 144 such headings.
  regulation/050413 has 14 of them and the corpus files all 35
  of its sections in body context, its schedules invisible.
  statute/23i09's "SCHEDULE 1 CONVENTION ON THE INTERNATIONAL
  RECOVERY OF CHILD SUPPORT…" heading (107 characters) fails
  the same gate (see F7).
- (c) Word tokens accepted as designations. `SCHED_HEAD`
  accepts any `[A-Z0-9]+` word after SCHEDULE/ANNEXE (the
  pattern is case-insensitive). regulation/070213 (Fire Code)
  EN: the block "Schedule of temporary shutdowns" (class
  `rulei-e`) switches the context to sch1. 400 sections are
  filed in sch1 in English and in body in French, producing
  400 English-only and 389 French-only divergence rows from a
  single non-schedule heading.
- (d) Revoked-schedule headings switch. Blocks classed
  `scheduleRevoked-e` with text "Schedule 81 Revoked: O. Reg.
  439/00, s. 1." match `SCHED_HEAD` and open a context,
  shifting the sch numbering of everything after them relative
  to the other language (several in regulation/900624).
- Severity: both. Divergence rows (11,898) and duplicates
  (716) are substantially artefacts of these four mechanisms
  plus F1/F2; fault sites in affected instruments carry wrong
  contexts.
- Disposition: fix the generator: test the schedule heading
  before skip classes (and on `schedule`-class blocks
  regardless of length), require a designation-shaped token
  (digits with optional decimal/letter, or a single letter),
  and do not switch on revoked headings.

---

## Medium findings

### F5. Internal references are checked against a flat label list; MODEL R3 and Basic.lean's own section identity say context-scoped

- Evidence: MODEL R3 states a bare citation is internal "in
  the same context (body or the same schedule) unless the text
  names a schedule", and `OnLaw/Basic.lean` states a section's
  identity is the pair (ctx, label), "never the label alone".
  But `labels()` flattens all contexts and `internalFaults`
  compares labels only; the extractor never detects
  "section N of Schedule 2" phrasing either. Recomputed from
  `src-data/cache.json`: 304 internal references pass the flat
  check although their target label does not exist in the
  citing section's context (74 are body citations whose target
  exists only inside a schedule; the rest are schedule
  citations to labels that exist only in the body or another
  schedule). This is an upper bound (a few may name a schedule
  in nearby text), but the check as built does not implement
  R3. Largest contributors: regulation/150311 (45),
  statute/91r18 (38, compounding F4a), statute/90e02 (31).
- Severity: fault lists only (internal faults, 18,116,
  understated by up to about 304, 1.7 percent).
- Disposition: fix the generator and the Lean check to scope
  internal references by context, or amend MODEL R3 and the
  Basic.lean comment to say the check is flat. As written, the
  documents overclaim.

### F6. English subsection-level federal citations are misfiled as internal references

- Evidence: `EXT_FEDERAL` for English matches only
  "section(s) N of the federal Act". There is no English
  subsection variant, while the French pattern does cover
  "paragraphe … de la loi fédérale". So "subsection 248 (1) of
  the Federal Act" is matched by `INT_SUB` as an internal
  reference to s. 248. At least 926 internal-fault citations
  have "Federal" inside their ±90-character context window
  (512 en-statutes, 414 en-regulations; statute/07t11: 255,
  statute/90i02: 221, regulation/260196: 98). The true count
  is higher: the window misses some, and phrasings like
  "subsection 400 (2) of the Federal regulations" are the same
  mechanism.
- Severity: fault lists only (internal faults overstated,
  external faults understated, in tax and benefits
  instruments above all).
- Disposition: fix the generator (add the English federal
  subsection pattern mirroring the French one).

### F7. Numbering restarts under non-schedule headings are modelled as duplicates and phantom sections

- Evidence: regulation/901029 (Survey Methods) is organised
  into 167 "METHOD n" parts (class `headingx-e`), each with
  sections 1, 2, 3 classed `section`. The corpus records them
  all in body context: the duplicates file's largest entries
  are this one regulation (label "1" ×167, "2" ×164, "3"
  ×161). statute/23i09: after the missed SCHEDULE 1 heading
  (F4b), the Convention's articles contribute numbered
  paragraphs classed `section`, manufacturing phantom sections
  labelled 1, 2, … (44 duplicates of "1") inside the Act's
  body context. The 716 duplicates are therefore dominated by
  unmodelled restart contexts (methods, and convention
  articles behind a missed heading), not by duplicated law.
- Severity: counts (section total inflated by restart and
  phantom sections) and the duplicates list.
- Disposition: disclose in README limits (numbering restarts
  under METHOD, FORM, and convention-article headings sit
  outside the body/schedule context model), or extend the
  context model. Note the disclosed treaty-article class
  covers citations to convention articles; the phantom-section
  and duplicate side of the same material is not disclosed.

### F8. French short-form Act names fail name resolution (English does not)

- Evidence: the French index's de-inversion of
  "municipalités (Loi de 2001 sur les)" yields only
  "Loi de 2001 sur les municipalités", and its token key
  includes the token "2001". Citations in the common short
  form "Loi sur les municipalités" match neither the exact key
  nor the token key. Result: 97 external faults target
  "Loi sur les municipalités" (plus 8 with a trailing comma),
  all false faults against a current statute (loi/01m25).
  English has no equivalent gap: the title variant
  "Municipal Act" is registered and shows 0 faults.
- Severity: fault lists only (external faults overstated by
  at least 105).
- Disposition: fix the generator (register year-free variants
  of inverted French names in the index).

---

## Low findings

### F9. Code-style instruments (Fire Code family) do not fit the section model; their internal fault lists are artefacts

- Evidence: regulation/070213 (Fire Code) is organised as
  Division / Part / Section / Subsection / Sentence, with
  labels like 1.1.1.4. All 626 of its English internal
  citations are recorded as faults, because citations name
  Subsection numbers (for example 1.2.1) that sit at a
  different level of the model's hierarchy. Its table-of-
  contents blocks (classes `table-e`, `tablebold-e`, not
  skipped and not inside `<table>` elements) are merged into
  sections and frontmatter and themselves emit citations
  (a frontmatter citation whose context reads "SECTION 1.1
  organization of this code Subsection 1.1.1. General…").
  Compounded by F4c's false schedule switch. Scope note: the
  province's largest code regulation, the Building Code
  (O. Reg. 332/12), does not appear in the fetched catalogue
  at all, so the corpus's coverage framing should not be read
  as including it.
- Severity: fault lists for code-style instruments (hundreds
  of false internal faults in the Fire Code alone); counts
  minor.
- Disposition: disclose in README limits (internal fault lists
  for code-style instruments are not meaningful at subsection
  granularity).

### F10. Phantom empty-label sections inflate the section count

- Evidence: 567 generated sections carry label "" (296
  en-regulations, 25 en-statutes, 23 fr-statutes, 23
  fr-regulations). They arise when a subdivision block or an
  unlabeled `section` block appears before any labelled
  section exists: reglement/030170 has 19 such sections
  accumulating `cont:` subdivisions; regulation/070315 has 9
  carrying `p:`/`sp:` subdivisions. MODEL B1 covers unlabeled
  section blocks only as continuations of a current section;
  the no-current-section case is unmodelled. References inside
  them are sited to a section that does not exist.
- Severity: counts only (divergences ignore empty labels).
- Disposition: disclose, or fix (treat pre-first-section
  material as frontmatter, as headings already are).

### F11. Unmodelled subdivision classes undercount subdivisions; image alt-text is parsed as law text

- Evidence: the full `<p>` class enumeration (401 distinct
  classes; MODEL B1–B4 name about 15) includes subdivision
  classes the generator treats as running text even in
  English: `subsubpara-e` (3,863 blocks), `defsubclause-e`,
  `defparagraph-e`, `subsubclause`, and the `S`-prefixed
  schedule family (`Ssection-e` 431 blocks in 125 documents,
  `Ssubsection-e`, `Sdefinition-e`; sampled instances are
  unlabeled descriptive or continuation text, so the damage is
  site attribution, not lost sections). Their text and
  references survive; only the subdivision tally (556,530) is
  understated. Separately, `Pnote-e` blocks (4,117) are image
  alt-text ("Text alternative: Sketch demonstrating Method
  1…"); regulation/901029's internal citations include
  citations extracted from sketch alt-text.
- Severity: counts (subdivisions understated); minor
  fault-site noise.
- Disposition: disclose in README limits.

### F12. The French plain external pattern cannot match year-bearing Act names (recall gap)

- Evidence: `EXT_PLAIN` fr requires the name to end in
  Loi/Code/Charte/Constitution, forbids digits in the name,
  and requires "de la" (so "du Code de la route" is also
  missed). A French citation that names "Loi de 2001 sur les
  municipalités" without italics can never match it. In
  practice e-Laws italicises these names: of 3,939 French
  external citations naming a "Loi de \<year\>…", 3,912 (99.3
  percent) arrived via the italic-marked pattern. The gap is
  therefore small but real, and asymmetric with English, whose
  plain pattern works because English names end in "Act".
- Severity: neither counts nor fault lists materially; a
  recall limit inside the already-declared "recall is not
  measured" limit, but the EN/FR asymmetry is not stated
  anywhere.
- Disposition: disclose in README limits, or widen the French
  pattern.

### F13. Process: the gate artefacts the CHARTER and MODEL rely on are absent, and the golden checker is written against a different API

- Evidence: there is no `golden/` directory and no
  `VERIFICATION.md` in the repository, although CHARTER.md
  (lines 49–63, 100–106), MODEL.md ("Test status"), and
  README.md (line 318, linking VERIFICATION.md) all treat them
  as load-bearing parts of the hard gate. `tools/check-golden.py`
  exits 1 with "no golden files found". Worse, its
  `generator_view` reads section keys `s["context"]`,
  `s["subdivs"]` and per-section `defs`, while `parse_doc`
  returns `ctx`, `subs`, and instrument-level defs: the
  checker would crash on the first real golden file. Under
  the CHARTER's own hard gate ("not complete while a declared
  assumption is untested, a golden case fails, or a
  model-audit finding is open"), the repo cannot currently be
  called complete.
- Severity: neither counts nor fault lists; it undermines the
  assurance story for all of them.
- Disposition: build the golden corpus against the real
  `parse_doc` API (and fix the checker), and record this audit
  as the model audit the CHARTER requires.

---

## Disclosed classes: confirmed present, behaving as described

- List-context citations (instrument named away from the
  citation): confirmed, e.g. regulation/901029's "Section 13,
  subsection 1" references into the Surveys Act framework, and
  statute/07t11's definition-section references. These are
  extraction limits as disclosed, not new defects. Size,
  measured Dec 9, 2026 by the reader-feedback review (seeded
  sample of 200 internal fault rows): citations of another
  instrument or document read as internal, this class and
  its lead-in, defined-name, and cited-document kin, make up
  about 84 percent of the 12,178 internal fault rows. See
  VERIFICATION.md, "Reader feedback correction, Dec 9,
  2026".
  Fix recorded Dec 9, 2026 (generator fix run): this class
  is fixed in the generator, in the review's class shares.
  Name scope across lists and lead-ins (about 56 percent of
  fault rows) is MODEL R9; defined and short names (about
  16 percent) are MODEL R10; cited documents (about 11
  percent) are the cited-document class, MODEL R11; and the
  missed-target classes (about 14 percent) are the R3
  restatement, the code intermediate levels (B7), the
  labelled-subsection sections (B7), and the reprinted
  articles index (T4). The scoped golden corpus for the
  fix is in golden/fix-classes/ (8 cases, all passing,
  including the two controls). The corpus was regenerated
  and every shard rebuilt; the new fault-list composition
  was measured directly on the new list (VERIFICATION.md,
  "Reader-feedback fix, Dec 9, 2026").
- Anaphoric citations: confirmed at scale; "that Act" (941)
  and "cette loi" (885) are the two largest external-fault
  targets, recorded as written per MODEL R6.
- Treaty/convention articles in schedules: confirmed,
  e.g. loi/90i10's 268 internal faults are Convention article
  citations ("l'article 44 de la Convention"). The citation
  side is as disclosed; the phantom-section side is F7.
- Citations inside tables excluded by design (B6): confirmed
  in sampling; no table-only citation class was found leaking
  into the corpus.
- Not-yet-in-force Y blocks excluded by design (B5):
  confirmed; the raw-class prefix test also catches the
  French `Y…-f` variants (for example `Ysubsection-f`).

## Anomaly samples checked and found clean

- Letter-only section labels: a full-corpus scan found zero
  `section` blocks whose label begins with a letter, and zero
  ambiguous "12A.1"-style labels that `SEC_LABEL` would
  truncate. `SEC_LABEL` correctly handles multi-decimal code
  labels (1.1.1.4) and labels with no trailing period
  ("1 The purposes of this Act…", statute/23i09).
- Lettered schedules: headings "SCHEDULE A/B/C/D" (88/67/97/76
  headings) do open contexts correctly when the heading text
  is short and the block is not skip-classed.
- Section sequences, matched instruments: regulation/070213 EN
  and FR both present 1,481 section-class blocks;
  regulation/900909 FR presents all 248; loi/05a11 FR presents
  all 44 section blocks (its loss is subdivisions and
  definitions only, F1).
- Name-index token collisions: the collision-dropping rule
  behaves as MODEL R5 describes in every sampled resolution;
  no misresolution to a wrong instrument was found.
- Regulation-by-number citations ("section 5 of Ontario
  Regulation 347") and the enabling-Act rule (R4) behave as
  designed in sampled regulations.
- Duplicates other than F4/F7 mechanisms: no sampled
  instrument showed genuinely duplicated law text behind a
  duplicates row; every large duplicates cluster traced to a
  restart context or a missed schedule switch.

## Bottom line for the verifier's numbers

- Sections (120,186): understated (F2 losses, concentrated in
  English regulations) and partly inflated (F7 phantom/restart
  sections, F10 empty-label sections). Not reliable as an
  exact count until F1/F2 are fixed and the corpus is
  regenerated.
- Subdivisions (556,530): materially understated for French
  (F1) and understated generally (F2, F11).
- Internal faults (18,116): pushed both ways: overstated by
  F6 (at least 926 federal misfiles) and F9 (626 Fire Code
  artefacts), understated by F5 (up to 304 context-scope
  passes) and by sections lost to F2.
- External faults (6,934): overstated by F8 (at least 105
  French short-form false faults); the section-level half of
  the check does not exist at all (F3).
- defRef faults (1,802): substantially overstated; 771 are
  fr-regulations faults against definitions the parser never
  recorded (F1), with a further EN contribution from F2.
- Divergences (11,898 rows; 7,697 French-only vs 991
  English-only sections): the asymmetry is substantially a
  parser artefact. Proven components: one false English
  schedule switch in the Fire Code accounts for 789 rows
  (F4c); one skipped English schedule heading in statute/91r18
  accounts for 319 rows (F4a); English section losses to F2
  (for example 353 French-only rows in regulation/910213,
  whose English copy retains 88 of 460 sections) manufacture
  French-only rows wholesale; missed French `footnote-f`
  schedule headings (F1) file French schedule sections as
  body sections. The divergence file should not be quoted as
  a fact about the two consolidations until the generator is
  fixed and the corpus regenerated.

---

## Dispositions (coordinator, Dec 8, 2026)

Every finding above was acted on before the corpus was
finalized. The follow-up audit (MODEL-AUDIT-2.md) re-checked
the fixes against the source.

- F1 (French -f classes): FIXED. base_class strips both
  "-e" and "-f". Follow-up audit confirms reglement/160305
  now matches its English twin subdivision for subdivision.
- F2 (block parser desync on unclosed citation spans):
  FIXED. The parser tracks skipped subtrees as a tag stack
  and closes a block on every </p>. regulation/900854 EN
  went from 14 recorded sections to 335.
- F3 (external references not checked at section level):
  DISCLOSED, not a bug under the pilot's definition of
  complete (the federal build checks at instrument level
  too). The README states the instrument-level scope
  plainly and names the section-level check as a limit.
- F4 (schedule context assignment): FIXED in all four
  parts. Headings are tested before their blocks are
  skipped, schedule-classed headings are honoured at any
  length, the designation token must be designation-shaped,
  and revoked schedule headings do not open a context.
- F5 (flat-label internal check): FIXED. The check compares
  (context, label) pairs in the generator and in
  OnLaw/Basic.lean (rule I1). The follow-up audit verified
  cross-context citations fault in both directions.
- F6 (no English subsection-level federal pattern): FIXED.
  The English pattern mirrors the French.
- F7 (numbering restarts under METHOD headings and in
  convention articles): DISCLOSED in the README limits.
  The F4b fix moved statute/23i09's convention articles
  into their schedule context; METHOD-part restarts remain
  as the source prints them and are named in the limits.
- F8 (French short-form Act names): FIXED. The name index
  registers a year-free variant of de-inverted French names.
- F9 (code-style instruments): DISCLOSED in the README
  limits (internal lists of code-style instruments are not
  meaningful at subsection granularity; the Building Code's
  absence from the catalogue is stated).
- F10 (phantom empty-label sections): FIXED. Pre-section
  material is front matter; no empty-label sections exist.
- F11 (unmodelled subdivision classes): FIXED in part.
  subsubpara, subsubclause, defparagraph, and defsubclause
  are now subdivisions; Pnote blocks are skipped. The
  S-prefixed schedule family stays running text, as MODEL
  B2 declares.
- F12 (French plain pattern cannot match year-bearing
  names): DISCLOSED in the README limits as a recall
  asymmetry (99.3 percent of such citations arrive in the
  italic form, which is covered).
- F13 (no golden corpus, broken check script): FIXED. The
  golden corpus exists (golden/), the checker was rewritten
  against the real parser API, and the final run passes 7/7.

Findings from the follow-up audit (MODEL-AUDIT-2.md):

- N1 (Y blocks inside tables excluded but not counted):
  FIXED. The Y test now runs in the table branch too;
  yblocksSkipped is 38,529. The generated Lean and every
  fault list are byte-identical before and after the fix.
- N2 (stale module docstring describing a flat label
  check): FIXED. The docstring now states the pair check.

No finding from either audit is open.
