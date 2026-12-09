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
