# Verification record: Lean Ontario Law

Close-out, Dec 8, 2026. This file holds the independent
verifier's recount, the per-item rulings on the handover
audit C findings, and the judge's verdict on the CHARTER
completion predicate. The verifier and the judge each worked
in a fresh context; neither is the generator's author.

## Independent verifier: PASS on all 7 items

The verifier's full report was delivered to the coordinator
and is summarized here from its measured results.

1. Counts recount: PASS. Recounted from the cached source
   records with the verifier's own code: 5,528 instruments
   (857 English statutes, 2,227 English regulations, 857
   French statutes, 1,587 French regulations), 136,170
   sections (72,354 English, 63,816 French), 778,742
   subdivisions, 128,462 internal references, 61,955
   external references, 3,085 definition references, 18,685
   table references (17,165 internal, 1,445 external, 75
   definition), 38,529 not-yet-in-force blocks skipped.
   Every number matches results/counts.json exactly.
   Spot checks against the raw official documents with the
   verifier's own independent HTML parser: statute/15g24
   (44 sections across body and sch1 to sch4, 356
   subdivisions, identities exact), regulation/000004
   (8 sections, 45 subdivisions), loi/00a03 (16 sections,
   163 subdivisions), all matching.
2. Fault lists: PASS, exact. The verifier recomputed every
   fault list from the cached records under the MODEL.md
   semantics and reproduced each results file row for row,
   in order: internal 12,178, external 12,566, definition
   references 1,132, duplicates 381, divergences 4,293.
   Zero differences.
3. Handover audit C items: PASS (see the per-item record
   below).
4. README agreement: PASS, no mismatches. Every headline
   number in README.md matches counts.json and the CSV row
   counts, including the internal split (English 6,420,
   French 5,758; regulations 8,779, statutes 3,399), the
   external split (English 6,208, French 6,358), the
   divergence breakdown (188 / 185 / 1,612 / 1,662 / 646),
   the 98 schedule-context rows inside the 381 duplicates,
   and the 3,274 of 4,293 divergence rows (76 percent) in
   the internal-reference-target class.
5. Build: PASS. results/build-log.txt records the library
   build and 79 PASS lines, one per Gen/ shard, 0 FAIL.
   The verifier re-ran four shards solo, each exit 0:
   Gen/fr-regulations-11.lean (the largest), and
   Gen/en-statutes-03.lean, Gen/en-statutes-04.lean,
   Gen/fr-statutes-01.lean. Tree grep: no sorry, no
   native_decide, no Mathlib import.
6. Golden corpus: PASS. The verifier ran
   tools/check-golden.py itself: 7 of 7 cases pass.
7. Federal lessons: PASS per item. Block attribution
   T1 to T6 stated in MODEL.md and followed; combined
   labels split or canonicalized in both languages before
   comparison (I2); table references their own class (B6);
   section identity the (context, label) pair in the
   generator and in OnLaw/Basic.lean (I1).

Noted observation (judge ruling (b): not a completion
blocker). In statute/15g24, schedule 1, section 38, one
subdivision label of 356 in that instrument reads `ss:`
in the generator's cache where the verifier's independent
parser reads `ss:(3)`. Section identities and the
subdivision count match, no headline number changes, and
no fault list depends on subdivision labels: the verifier
reproduced all five fault and divergence files row for row
with the difference present.

## Handover audit C: per-item disposition at close-out

- Item 3(a), decimal-endpoint ranges escaping the I2 split:
  FIXED in the generator before this close-out (canon_label
  canonicalizes a cross-boundary range to the hyphen
  spelling in both languages, MODEL.md I2) and the corpus
  was regenerated. Evidence: divergences fell from 4,309 to
  4,293; the verifier found zero divergence rows carrying
  "11-11.2", "2.1-4", "7.2-8", "13.6.3-13.9", or their
  French "à" twins, and confirmed each such label now
  exists in the cache exactly twice (English and French)
  in the canonical spelling. The two range-shaped labels
  that remain in the section divergence rows
  (O. Reg. 170/03, French schedule labels "17-7" and
  "18-7") are single hyphenated designations under the I2
  guard, not ranges.
- Item 3(b), duplicates from restarts inside one schedule
  context: CARRIED, disclosed. 98 of the 381 duplicate rows
  sit in schedule contexts; the largest cluster is
  Schedule 1 of O. Reg. 170/03 (24 rows in each language).
  The split is printed in the README Results section, and
  the class is described in the README limits.
- Item 3(c), faults concentrated in a not-in-force block:
  NOT FOUND by the audit and confirmed at close-out. The
  not-yet-in-force golden case (statute/90f32) contributes
  no fault rows; Y blocks are excluded before extraction
  (38,529 blocks).
- Item 3(d), definition faults for terms defined in the
  instrument's own text: FIXED as a class, in two parts.
  (i) The own-text harvest no longer depends on a section
  block being open: reprinted conventions state their
  definitions in lettered paragraphs under article
  headings, and the gate on an open section lost exactly
  those terms. statute/02i18's harvested terms rose from 2
  to 59, including "internal transaction", and the
  instrument now has no definition-fault rows at all.
  (ii) A definition reference whose own words place the
  definition in another instrument is not recorded as a
  local definition reference (MODEL.md R7): the audit's
  second instance, statute/07t11 "investment tax credit",
  turned on this rule, not on a harvest miss, since the
  Act defines "adjusted gross federal investment tax
  credit" at s. 49 and every use of "investment tax
  credit" in it names subsection 127 (9) of the Federal
  Act as the definition's home. Corpus effect of the two
  parts: definition references 3,421 to 3,085, definition
  faults 1,557 to 1,132, table definition references 77
  to 75. The verifier confirmed no fault row remains for
  either audited term.
- Item 1 scope note, stale figure in MODEL-AUDIT-2.md
  (yblocksSkipped 32,840): CORRECTED in place at close-out;
  the current figure is 38,529 in results/counts.json, and
  finding N1 (Y blocks inside tables not counted) is fixed
  in the generator.
- Golden gaps: the corpus has no case for a schedule
  reprinting another instrument (MODEL.md T4; the one
  clean candidate is 216 section blocks, over
  hand-writable size) and no case for a schedule heading
  classed `footnote-e`. Both are recorded in
  golden/README.md, the T4 gap is named in the README
  limits, and T4 is covered by the model audit's sampling
  (MODEL-AUDIT-2.md item 1(d)). The judge ruled under
  CHARTER unit 8 that these named, audit-covered gaps do
  not block completion.

## Judge: units 1 to 6, 8, 9 PASS; unit 7 completed by this push

The judge ruled in a fresh context on the CHARTER
completion predicate, per unit:

- Unit 1 (coverage, context, named exclusions): PASS.
- Unit 2 (reference checks proved per instrument, exact
  fault lists, layers never blurred, extraction labelled
  and measured): PASS.
- Unit 3 (results complete): PASS.
- Unit 4 (clean build, no sorry, no native_decide, no
  extra axioms): PASS. The build log discloses that
  Gen/en-statutes-03.lean was killed once under memory
  contention with a parallel build on the shared machine
  and passed on a solo re-run, which the verifier repeated
  (exit 0).
- Unit 5 (branding): PASS.
- Unit 6 (README exact and honest): PASS.
- Unit 7 (pushed, remote HEAD equals local HEAD): ruled
  PENDING-PUSH at judging time, not a failure of the
  build; it is completed by the push that carries this
  file, with remote HEAD verified equal to local HEAD at
  push time.
- Unit 8 (the hard gate): PASS. Every golden case passes
  (7 of 7 on the verifier's own run); no model-audit
  finding is open (MODEL-AUDIT.md F1 to F13 fixed or
  disclosed in the README limits; MODEL-AUDIT-2.md N1 and
  N2 fixed); the recorded golden gaps are named open in
  the README limits and golden/README.md and are covered
  by model-audit sampling, and the judge ruled they do
  not block completion.
- Unit 9 (the four federal lessons ruled per item): PASS.
  The judge ruled the README's PROVISIONAL banner must be
  removed, since the audit reports per item and the golden
  corpus passes with the federal-lesson cases included;
  the banner was removed at close-out, changing no count
  and no fault list.

## Carried cautions

- Duplicates (381): 98 rows sit in schedule contexts, where
  numbering restarts under headings the context model does
  not split; the largest cluster is Schedule 1 of
  O. Reg. 170/03, 24 rows in each language. The headline
  mixes genuine duplicates with those restart artefacts;
  the split is printed in the README.
- Divergences (4,293): 3,274 rows (76 percent) are
  internal-reference targets present in one language only,
  a class that measures pattern-extraction asymmetry
  between the two languages' extractions as well as legal
  difference. A divergence row is a candidate, not a
  verdict; the caution is printed in the README.

## Post-push verification and Neon judge addendum, Dec 9, 2026

This section was appended after the push, in a
documentation-only remedy commit. No count, fault list, or
generated file changed.

- Unit 7, verified after the push: the push carried the
  content commit rebased onto the repo's stub initial commit
  as e2317b5 ("Lean Ontario Law: Ontario consolidated law
  formalized in Lean 4"). After the push, remote HEAD
  e2317b5fc40ebd77fd6d074cee07a8799d7a9cce was verified
  equal to local HEAD by `git ls-remote` against
  git@ssh.github.com:richardsondx/lean-ontario-law.git,
  done by the parent agent at push time. The GitHub page
  for richardsondx/lean-ontario-law shows the rendered
  README. Unit 7's two clauses are therefore evidenced
  after the fact, not only asserted inside the pre-push
  commit, where the judge record above could only rule
  the unit PENDING-PUSH.
- Unit 5, branding evidence: the asset files committed
  under assets/ are flag.svg (the flag of Ontario at its
  1:2 proportions, source: Wikimedia Commons,
  File:Flag of Ontario.svg, public domain), flag.png (the
  flag rendered as a raster), banner.svg and banner.png
  (the social banner, 1280 by 640, the flag over a clean
  text wordmark), and favicon.svg (the small mark, the
  flag's geometry). The README's Branding section lists
  them; the verifier's seven items above did not cover
  assets/, and this listing is the record for the unit.
- Unit 4, the basis of the no-extra-axioms claim, stated
  exactly: the shard theorems are proved by plain
  `decide`; the tree grep recorded in item 5 found no
  `sorry` and no `native_decide`; and no `#print axioms`
  run over the shards is recorded. The claim therefore
  rests on `decide` adding no axioms beyond core Lean,
  not on a recorded axiom audit of the shards.
- MODEL.md precision caveat: the README's Results section
  discloses the close-out R7 caveat on the precision
  sample (the sample's definition stratum was judged
  under the earlier, wider definition-reference rule,
  before the R7 tightening removed 336 references).
  MODEL.md's precision note now cross-references that
  caveat; the cross-reference is the only MODEL.md change
  in this remedy, and no rule changed.
- The Neon judge's scoped dissent: an independent outside
  judge (google/gemini-4-neon on OpenRouter, a different
  model family from the builders, verifier, and judge of
  this repo) reviewed the five record documents and ruled
  DISSENT, scoped to the close-out completion verdict. Its
  four grounds were record defects, all remediable in
  documentation: the Unit 8 rationale in this file
  overclaimed that both recorded golden gaps are named in
  the README limits (only the T4 reprinted-schedule gap
  was; the footnote-e schedule-heading gap was not, and
  is now added to the README limits by this remedy); the
  README's Catalogue notes carried an arithmetic and
  statute-count contradiction (now rewritten from the
  recorded catalogue data, in this remedy); Unit 7 was
  attested inside the pre-push commit rather than verified
  after the push (recorded above); and Unit 5 had no
  verifier evidence in this record (recorded above). The
  judge confirmed that the core generated counts, the
  fault-list consistency, and both required cautions are
  internally consistent, and no count or fault list was
  impugned. The full verdict is filed outside this repo
  at ~/workspace/neon-judge-ontario-alberta-2026-12-09.md
  in the program workspace.

## Reader feedback correction, Dec 9, 2026

- The feedback: a reader with earlier experience of the
  Ontario corpus sampled 760 rows of results/faults-internal.csv
  against e-Laws and reported that most internal fault rows
  are extractor edge cases, not references to missing
  sections: citations of another instrument read as internal
  (the instrument named after a list of sections, named once
  in a lead-in, or named by a short or defined name), citations
  of documents that are not legislation, and sections that
  exist but sit outside the citing context or below the level
  the index carries. The reader also named the inverse
  problem: a citation of another instrument read as internal
  passes the internal check when the citing instrument carries
  the same section number, and the real citation is then never
  checked as external. The reader put genuine dangling
  references at about 0.4 percent of the list and named two:
  the Environmental Protection Act, s. 179 (2), citing
  s. 178, repealed in 2001; and the Social Contract Act, 1993,
  s. 49 (1) (f), citing ss. 42 to 45, which the consolidation
  no longer carries.
- The review: the project checked the feedback with its own
  seeded samples (200 internal fault rows, seed 20261209;
  100 resolved internal citations, seed 20261211), each row
  read against the citing text in the cached source. The
  review confirmed the feedback in substance. Of the fault
  sample, as estimates: about 84 percent are citations of
  another instrument or document read as internal; about 14
  percent point at sections present in the same instrument
  but missed by the index or the context rule (self-citations
  across contexts alone are 1,190 of the 12,178 rows); about
  0.5 percent, roughly 60 rows, are genuine. Both named
  defects verified verbatim against the cached source. For
  the inverse problem, about 1,600 resolved internal
  citations carry an instrument name attached to the citation
  in the recorded text and look misresolved on sampling, and
  about 1,400 of those have no external record beside them;
  that is a floor, and the true total is larger by an amount
  the method cannot bound.
- The corrections: the README Results section no longer
  extends the 97.0 percent overall extraction precision to
  the fault lists, and its account of the internal list now
  states the composition above, names the two verified
  defects, credits the reader, and states that 12,178 counts
  unresolved extracted citations. The README Limits section
  now records the inverse problem with its floor. MODEL-AUDIT.md
  now carries the size estimate beside the list-context
  citation class it already disclosed.
- What stands: the verifier's claims in this file stand as
  written. The fault lists were reproduced row for row from
  the cached records, and the Lean theorems prove the lists
  exact for the extracted references. What changed is the
  README's account of what the internal list contains. No
  published number, fault list, or generated file changed in
  this correction. A generator fix for the classes above is
  planned; when it lands, the references will be extracted
  again and every list recounted, and that recount will be
  recorded here.
