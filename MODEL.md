# Modeling assumptions register: Lean Ontario Law

Adopted under the verification standard in CHARTER.md. Every
assumption the generator (`tools/generate.py`) makes about the
Ontario e-Laws source is declared here. Each assumption is
either tested by the golden corpus (`golden/`,
`tools/check-golden.py`), covered by the model audit, or named
as open in the README limits. The hard gate: this repo is not
complete while a declared assumption is untested, a golden case
fails, or a model-audit finding is open.

## What the source is

- A1. The e-Laws JSON API documents are the official
  consolidated law. Each document's `content` field is classic
  e-Laws HTML. The generator parses that HTML, nothing else.
- A2. The catalogue item's `act` field names a regulation's
  enabling Act. The doc's `actName` fields name the instrument
  itself, in English and in French.

## What a block is

The HTML is a flat run of `<p>` elements. The class attribute
carries the structure. The generator's reading:

- B1. A block whose class is `section` (statutes) or
  `section-e` (regulations) opens a new section. Its leading
  label (for example "12.", "12.1", "0.1") is the section's
  designation. A `section` block with no label is a
  continuation of the current section and is counted as one
  "cont:" subdivision of it.
- B2. Classes `subsection`, `paragraph`, `subpara`, `clause`,
  `subclause`, `definition` (and their suffixed regulation
  forms) are subdivisions of the current section. `defclause`
  counts as a clause, `firstdef` as a definition. The source
  suffixes block classes by language edition: `-e` in English
  regulations, `-f` in French ones; both suffixes are stripped
  before matching. `subsubpara`, `subsubclause`, `defparagraph`,
  and `defsubclause` are subdivisions too. The `S`-prefixed
  schedule family (`Ssection-e` and kin) is treated as running
  text: sampled instances are descriptive or continuation
  text, not labelled sections.
- B3. A heading block whose text starts with SCHEDULE (EN) or
  ANNEXE (FR), with a designation-shaped token after the word
  (a number, a decimal, or a single letter), opens a schedule
  context, named sch1, sch2, ... in order of appearance. The
  heading is honoured at any length when the block is classed
  `schedule`, and in other blocks under 90 characters, so
  operative text that opens with the word Schedule is not a
  heading. Section numbering restarts inside a schedule: a
  section's identity is its context (body, sch1, ...) plus
  its label. Old regulations class some schedule headings as
  `footnote-e`, and some headings carry history classes
  (`footnoteLeft`, `amendments`); both are honoured as
  headings. A heading for a revoked schedule does not open a
  context.
- B4. Blocks classed `amendments` or `footnoteLeft`, citation
  spans inside text (amendment credits), table-of-contents
  classes (including the Fire Code's `table` and `tablebold`
  contents blocks), `Pnote` blocks (image alt-text and
  editorial notes), and `chapter`, `shorttitle`, and
  `headnote` blocks carry no law structure and are skipped.
  A subdivision or unlabeled section block that appears
  before the first labelled section is front matter, not a
  section: no empty-label sections are created.
- B5. A block whose class starts with Y is not-yet-in-force
  replacement text. It is excluded and counted (the count is
  reported per build in `results/counts.json`). The corpus
  describes the law in force in the consolidation. One
  interaction of this rule is stated plainly (reader-feedback
  review, Dec 9, 2026): an in-force section that cites a
  not-yet-in-force section of the same Act faults, because
  the target is excluded here. Example: the Veterinary
  Professionals Act, 2024, s. 100 (in force) cites the Act's
  own s. 93, which sits in a not-yet-in-force Part. The row
  is a real internal fault row produced by this scope rule,
  not a drafting defect and not an extraction error, and the
  README limits name it.
- B7. Sections present in the text but classed as
  subdivisions, and the intermediate levels of code-style
  instruments (reader-feedback fix, Dec 9, 2026):
  (a) a subsection-class block whose text opens with a
  section label and a subsection designator ("5. (1) ...",
  O. Reg. 135/98 s. 5) opens that section; the block is its
  first subdivision. (b) In a code-style instrument, a
  section label with four or more dotted components
  (1.1.1.4) carries its intermediate "Section" levels
  (1.1, 1.1.1) with it: every proper prefix with two or
  more components is added as a label-only section in the
  same context, because the codes cite that level by
  number ("Section 5.3"). Ordinary dotted labels of three
  or fewer components are untouched.
- B6. Text inside `<table>` elements carries no section
  structure, so it never creates sections or subdivisions.
  References inside table text are a class of their own
  (table references): they are extracted with the same
  patterns, sited at the containing section, counted in
  `results/counts.json`, and listed in
  `results/table-refs.csv`, but they never enter the main
  reference classes and never enter the Lean data. Tables in
  this source carry set fines, fees, and forms whose numbers
  read as section citations; keeping them in their own class
  is what keeps the main classes clean. Table-of-contents
  tables are not table text for this rule (B4 classes are
  skipped first).

## Section identity

- I1. A section's identity is the pair (context, label):
  its part or schedule context plus its designation.
  Numbering restarts inside each schedule, so the label
  alone never identifies a section. Internal references are
  checked against the identities in the context they name
  (R3), in Lean as in the generator.
- I2. A combined or ranged label on one block ("69-76",
  "42.2-42.6", "12.1.1 à 12.1.6", "8 et 9") is split into
  the individual designations it covers, in both languages,
  before any count or English/French comparison. The block's
  text and subdivisions stay with the first designation;
  each further designation is a label-only section. The two
  consolidations print the same repealed ranges in
  different combined forms (hyphen in English, "à" in
  French), so an unsplit range manufactures false
  divergences. A label whose parts have different dotted
  prefixes ("3-1.1", "15.1-1") is a single designation in a
  hyphenated numbering scheme, not a range, and is not
  split. One range form cannot be split arithmetically: a
  range whose endpoints cross a dotted prefix boundary
  ("11-11.2", "2.1-4", "13.6.3-13.9"). The designations
  inside it cannot be enumerated (11 to 11.2 steps by 0.1;
  2.1 to 4 does not), so it stays one section, but its
  identity is canonicalized to the hyphen spelling in both
  languages ("11 à 11.2" in French is the same combined
  label as "11-11.2" in English). Without the
  canonicalization, the separator spelling alone
  manufactured paired divergence rows (handover audit C,
  Dec 8, 2026, item 2; fixed in the generator's
  canon_label).

## Block attribution: whose references a block's are

- T1. Amendment history (`amendments`, `footnoteLeft`
  blocks, and the citation credit spans inside text): the
  citations in them belong to the amending instruments and
  to the instrument's history, not to the law the block sits
  in. They are excluded (B4).
- T2. Not-yet-in-force text (Y classes): its references
  belong to the future version of the instrument, not to
  the consolidation in force. Excluded and counted (B5).
- T3. Editorial notes (`Pnote`) and headnotes: any citation
  forms in them belong to the editor's apparatus, not to
  the law. Excluded (B4).
- T4. A schedule that reprints another instrument (a
  convention, or a code enacted as a schedule, as in the
  Health Professions Procedural Code): the reprinted text's
  references belong to the reprinted instrument. In this
  corpus they are sited in the schedule's context, internal
  references are checked only within that context, and
  external citations are recorded as the reprinted
  instrument's citations from that site. The corpus does not
  split a host instrument into two instruments. The
  reprint's own articles are indexed in the schedule
  context (reader-feedback fix, Dec 9, 2026): conventions
  print their articles as heading blocks ("«Article 7»"),
  and such a heading inside a schedule context opens a
  section with the article's number in that context, so
  citations inside the reprint resolve against the
  reprint's articles.
- T5. Related-provisions blocks: the Ontario source has
  none. A full enumeration of block classes across the
  corpus (401 classes) and a heading search found no
  related-provisions block type in e-Laws; the French words
  "dispositions correspondantes" occur only as ordinary law
  text. There is therefore no attribution rule to state for
  a block type that does not exist here. (This is one of
  the four federal lessons checked against the Ontario
  source on Dec 8, 2026; the other three are I2, B6, and
  I1.)
- T6. Form templates inside schedules (the `paranoindt`
  family and its kin): their text belongs to the host
  instrument's schedule and is sited by context alone when
  the schedule has no sections (R2). Drafting instructions
  inside a form ("«choose section 344 or section 344.1»")
  are not citations (R2).

## What a reference is, and what it belongs to

- R1. A reference belongs to the section whose text contains
  it. Front-matter text before the first section belongs to a
  synthetic "frontmatter" context.
- R2. References are extracted from visible text only, by the
  patterns in `tools/generate.py`, English and French mirrored.
  Italic spans are wrapped in « » markers before stripping, so
  a citation that names an instrument in italics ("section 12
  of the «Criminal Code»") is distinguishable from plain text.
  A reference carries a provision number: a bare mention of
  an instrument by name, with no section or subsection
  number, is not a reference and is not recorded. Text inside
  a schedule that has no numbered sections of its own (a form
  schedule, say) is sited by its context alone ("sch3"),
  never merged into the front matter.
- R3. A bare citation ("section 12", "subsection 5 (2)",
  "article 12", "paragraphe 5 (2)") is an internal reference
  to the same instrument. It resolves against the citing
  section's own context first (body or the same schedule);
  if the label is absent there but present in another
  context of the same instrument, it resolves against that
  context, the body first and then contexts in document
  order. It faults only when no context of the instrument
  carries the label. A citation that names a schedule
  ("section 5 of Schedule 2") targets that schedule's
  context, and only that context. A citation to a schedule
  or part as a whole, with no section number, is not
  extracted. Clause-form citations that carry their section
  number directly ("clause 5 (1) (b)") are internal
  references to that section.
  Restated Dec 9, 2026, on the reader-feedback review's
  evidence: 1,190 of the 12,178 internal fault rows (9.8
  percent) had their target present in the same instrument
  under another context, because schedules cite the body's
  sections in bare form ("section 218 of this Act" from
  Schedule 1 of the Education Act) and the body cites
  schedules'. The original same-context-only reading made
  those self-citations faults. The wider reading is what
  the drafting does; the check in the generator
  (`resolve_pair`) and the position spelled into the Lean
  triples ("ctx:label" for a cross-context target) both
  implement it, so the kernel proof covers the restated
  rule, not the old one.
- R4. In a regulation, "section N of the Act" / "article N de
  la Loi" with no name cites the enabling Act named in the
  catalogue (assumption A2). In a statute, the same words cite
  the statute itself and are internal.
- R5. A citation that names an instrument resolves to the
  Ontario index by name: exact normalized match first, then a
  stopword-free token-set match, with colliding token keys
  dropped. French catalogue names are inverted ("municipalités
  (Loi de 2001 sur les)"); the index carries the de-inverted
  form ("Loi de 2001 sur les municipalités") that citations
  use. Only statutes are registered as citation targets.
- R6. A citation of a regulation by number ("section 5 of
  Ontario Regulation 347") and an anaphoric citation ("section
  5 of that Act", "article 5 de cette loi") are recorded as
  external references to the name as written. They do not
  resolve against the index, by design: the index is keyed by
  instrument, not by regulation number or by antecedent.
- R7. A definition reference ("the definition of “owner”",
  "la définition de «propriétaire»") is checked against the
  terms defined in the same instrument only (local scope).
  The defined terms are harvested from definition-class
  blocks, and also from definitions printed in the
  instrument's own running text: a block that opens with an
  optional clause label, a quoted term, and "means" or
  "includes" (French: «terme» s'entend, signifie, désigne,
  or comprend), or a quoted single formula symbol followed
  by "is" (French: est, représente), is a definition
  wherever it sits. Reprinted conventions print their
  definitions as lettered paragraphs, and formula sections
  define their symbols in equation and paragraph blocks;
  both classes faulted before this harvest existed
  (handover audit C, Dec 8, 2026, item 3). A term harvested
  this way enters the defined-term list; it is not a
  separate subdivision unit, because its block is already
  counted under its own kind. The harvest does not depend on
  a section block being open: a reprinted convention states
  its definitions under article headings, where no section
  is open, and an earlier gate on an open section lost
  exactly those terms (statute/02i18, "internal transaction";
  fixed at close-out, Dec 8, 2026). A definition reference
  whose own words place the definition in another
  instrument ("the definition of “investment tax credit” in
  subsection 127 (9) of the Federal Act", a definition "of
  the «Criminal Code»") is not a local definition reference
  and is not recorded as one: the term's home is the named
  instrument. Only the clause immediately after the term is
  read for this, so a local "definition of “X” in
  subsection 1 (1)" is unaffected. The anaphoric form
  ("in subsection 127 (9) of that Act") counts as external
  only when the same passage has already anchored that
  section number to the Federal Act; a bare "of that Act"
  with no anchor stays local. (The audit's second
  instance, statute/07t11, turned on this rule, not on a
  harvest miss: the Act defines "adjusted gross federal
  investment tax credit" at s. 49, and every use of
  "investment tax credit" in it names subsection 127 (9) of
  the Federal Act as the definition's home.)
- R8. Labels are compared as exact strings after whitespace
  normalization. "12.1" and "12.10" are different sections;
  no numeric comparison is done.
- R9. Name scope across lists and lead-ins (reader-feedback
  fix, Dec 9, 2026). An instrument name that leads or
  trails a citation list governs every citation in the
  list: a trailing name after a list of sections or of
  subsections with their designators ("subsections 123
  (1), 128 (7) and 151 (2) of the «Highway Traffic Act»")
  makes every number in the list a citation of the named
  instrument, and a lead-in that names an instrument or a
  defined name once ("the following provisions of the
  grant regulation: ...") governs the bare list items
  after it. Inside a governed lead-in region, a number the
  citing instrument itself carries stays internal, and a
  citation that names another instrument in its own words
  ("sections 46 and 86.1 of the Act") is not governed.
  Range forms ("sections 42 to 45 of the Act" in a
  regulation) are citations of the enabling Act under R4,
  one reference per number in the range.
- R10. Defined and short names (reader-feedback fix,
  Dec 9, 2026). Where the citing instrument's own text
  defines a short name as another instrument ("“grant
  regulation” means Ontario Regulation 195/15"; "“A.D.E.
  regulation” means Ontario Regulation 197/15"), citations
  of that name are citations of the instrument it names,
  recorded external in the by-number form. A fixed list of
  generic short names is likewise recorded external under
  the name as written: "the Code" and "du Code", "the
  General Regulation", "the Federal Regulation", the year
  regulations ("the 2017 Regulation"), "the old Act", "the
  former Act", "the Agreement", "ce règlement" and kin.
  These names name another instrument or a document, never
  the citing instrument's own sections.
- R11. Cited-document class (reader-feedback fix, Dec 9,
  2026). Documents that are not legislation (zoning
  by-laws, Ministry publications, the Rules of Civil
  Procedure, and any document an instrument defines by
  title, such as the Treasury Board Compensation
  Directive) are cited documents: a citation of their
  provisions is recorded as an external-class record under
  the document's name as written, never as an internal
  reference. A citation tied to the document's own parts
  ("Sections 1, 2 and 3 of Appendix A" of the Directive)
  belongs to the document even when the citing instrument
  carries the same numbers itself.

## What is excluded, and why

- E1. One fetched document set is excluded: the French
  Major-General Sir Isaac Brock Day Act, 2012 (loi/12m02),
  which the official API does not serve (HTTP 404). Named in
  results/counts.json.
- E2. Table text never enters the main reference classes or
  the Lean data (B6: it is counted as its own class), and
  not-yet-in-force blocks are excluded (B5).
- E3. Amendment history and citation credits (B4): they are
  provenance, not law structure.
- E4. Instruments the catalogue lists under "repealed" or
  other non-current selections are not fetched: the build is
  the current consolidation only.

## Test status

- Golden corpus: `golden/`, checked by
  `tools/check-golden.py` on every generator change. Seven
  cases (six instruments plus the Education Act
  combined-label pair record), all passing on the final
  generator. The pair record's expected English/French
  divergence for statute/90e02 is zero, and the generator
  reproduces it exactly. The reader-feedback fix classes
  (R9 to R11, R3 as restated, B7, T4) carry their own
  scoped corpus in `golden/fix-classes/` (eight cases,
  including the two controls: a genuine internal citation
  in O. Reg. 485/16 s. 5, and the EPA s. 179 (2) canary,
  whose citations to repealed s. 178 must stay internal
  faults). The same checker command runs both corpora and
  compares the scoped cases at their named sites.
- Model audit: two audits, recorded in MODEL-AUDIT.md
  (findings F1 to F13 against the first generator, with the
  disposition of each) and MODEL-AUDIT-2.md (the four federal
  lessons checked against the source, per item).
- Precision of the extraction patterns (R2): measured on a
  hand-judged stratified sample of 200 from the final
  generator, 97.0 percent overall (internal 92.5 percent in
  each language, external and definition references 100
  percent), in results/precision.json. Recall is not measured
  and is not claimed (B6 and the pattern coverage are the
  known recall limits). One caveat on this measurement: the
  sample was judged under the definition-reference rule as it
  stood before the close-out R7 tightening removed 336 of
  3,421 definition references; the README's Results section
  states that caveat, and it applies to this note.
  Re-measured after the reader-feedback fix (Dec 9, 2026)
  on a fresh sample of the same size and method (seed
  20261219): 96.5 percent overall (English internal 85.0
  percent, French internal 97.5 percent, external and
  definition references 100 percent), in
  results/precision.json, which now holds the new
  measurement; the earlier figures stand in the README's
  Results section as the earlier generator's account.
