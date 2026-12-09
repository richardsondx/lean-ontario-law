# Steward charter and run record: Lean Ontario Law

## The job

The Ontario pilot of the provincial and territorial law in Lean
program, approved by Richardson Dec 8, 2026: build the Ontario
repo to the same definition of complete as the federal repo
(lean-canadian-law), from Ontario's official source only, and
push it as a public repo. No rules layer. Nothing posted to X
or anywhere else.

## Scope

The structure layer and the reference-proof layer, for Ontario
law as published by e-Laws:

- every current consolidated statute and regulation the
  official source serves, English and French (5,528 documents:
  857 English statutes, 2,227 English regulations, 857 French
  statutes, 1,587 French regulations), as generated Lean values
- kernel-proved reference checks per instrument (internal,
  external, definition references), over references extracted
  from the untagged official text by documented patterns, with
  the extraction precision measured on a hand-judged sample
- executable checks for duplicate designations and for
  English/French structural divergence
- a generated results folder, a full build record, branding,
  README

Out of scope: the typed rules layer; meaning-level
English/French comparison; an Act-family scope rerun of the
definition check; the other 12 provinces and territories (each
is its own Steward run; source plans for them are a separate
deliverable of the pilot, kept outside this repo).

## Verification standard (adopted Dec 8, 2026)

Adopted from the program brief,
`~/workspace/provincial-law-lean-BRIEF.md`, on Richardson's
order of Dec 8, 2026. The brief's text is the canonical
wording for now; the federal CHARTER will carry the canonical
text once its fix unit lands. The standard, in substance:

1. The generator declares its modeling assumptions in
   writing: what a reference belongs to, how labels are
   compared, what each block type in the source means, what
   is excluded and why. For Ontario that register is
   [MODEL.md](MODEL.md).
2. A golden corpus: a few instruments whose expected
   structure and references are written by hand from the raw
   official source by an agent who is not the generator,
   covering every block type the source has. The generator
   must reproduce them exactly, checked on every generator
   change. Ontario's golden corpus is in `golden/`, checked
   by `tools/check-golden.py`.
3. A model audit role, separate from the verifier: it starts
   from the raw source and the statute text, reads the
   generator's rules, and hunts for classes of legal material
   the rules misread, sampling by anomaly (biggest clusters,
   strangest labels, most-faulted blocks). Its record is in
   VERIFICATION.md.
4. Hard gate: this repo is not judged complete while a
   declared assumption is untested, a golden case fails, or
   a model-audit finding is open. Any item open at push time
   is written into the README limits.

Ontario difference, noted explicitly as the standard
requires: the federal source tags its references, so the
federal golden corpus tests parsing only. Ontario's source
does not tag references, so the Ontario golden corpus tests
parsing and reference extraction together, and the extraction
patterns carry a measured precision (results/precision.json)
that the federal build does not need.

## Completion predicate

The run is done when all of these hold, checked by an
independent verifier and a judge in fresh context:

1. The generator covers every document the official source
   serves, with part/schedule context in section identity.
   Exclusions are named, with the source-side reason.
2. Reference checks are proved in Lean per instrument, with an
   exact fault list per instrument. Kernel proofs and
   executable checks are never blurred, and the untagged-text
   extraction is labelled and measured wherever its numbers
   appear.
3. results/ holds the full generated fault lists, counts, and
   the precision measurement.
4. The library builds and every shard checks from a clean
   state: no sorry, no native_decide, no extra axioms.
5. Branding files exist under assets/ and the SVGs render.
6. README.md states the real generated counts, the method, the
   results with honest breakdowns, the build, the reproduction
   steps, the sources with dates and licence terms, and the
   limits.
7. The repo is pushed: remote HEAD equals local HEAD, and the
   GitHub page shows the README.
8. The verification standard's hard gate holds: every
   assumption in MODEL.md is tested by the golden corpus or
   the model audit or is named open in the README limits;
   every golden case passes; no model-audit finding is open.
9. The four federal lessons (adopted Dec 8, 2026, after the
   federal build's post-verification findings) are each ruled
   on against the Ontario source, in MODEL.md and by the
   model audit reading the source behind each item: block
   attribution (T1 to T6), combined labels split in both
   languages before any comparison (I2), table references
   classed separately from the start (B6), and section
   identity (I1). Until the audit reports per item and the
   golden corpus passes with those cases included, every
   count and fault list in this repo is PROVISIONAL and the
   README says so; headline numbers stand as final only when
   this unit passes.

## Unit record

Close-out, Dec 8, 2026. Full record in VERIFICATION.md.

- Generator: PASS. 5,528 instruments, 136,170 sections,
  778,742 subdivisions, 193,502 extracted references
  (128,462 internal, 61,955 external, 3,085 definition),
  18,685 table references in their own class, 79 shards.
- References: PASS, kernel-proved per instrument, exact
  fault lists. Faults: internal 12,178; external 12,566
  (all in the class "named instrument not in the Ontario
  index"); definition references, local scope, 1,132.
- Results: PASS, all generated. Duplicates 381 (executable;
  98 rows in schedule contexts, disclosed in the README).
  Divergences 4,293 rows (executable; 76 percent are
  internal-reference-target rows, a candidate class, not a
  verdict; disclosed in the README).
- Build: PASS. Library builds; all 79 shards checked,
  79 PASS lines in results/build-log.txt. One shard
  (Gen/en-statutes-03.lean) was killed once under memory
  contention with a parallel build on the shared machine
  and passed on a solo re-run, repeated by the verifier.
- Branding: PASS. Ontario flag, banner (SVG and 1280x640
  PNG), favicon.
- README: PASS, with the limits section naming every
  queued or open item. The PROVISIONAL banner was removed
  on the judge's ruling, changing no count.
- Golden corpus: PASS, 7 of 7 on the coordinator's run and
  on the verifier's own run of tools/check-golden.py.
  Named gaps, ruled non-blocking by the judge under unit
  8: no golden case for a schedule reprinting another
  instrument (MODEL.md T4, covered by model-audit
  sampling) and none for a schedule heading classed
  `footnote-e`; both recorded in golden/README.md, the
  T4 gap also in the README limits.
- Model audits: PASS, no finding open. MODEL-AUDIT.md
  F1 to F13 fixed or disclosed in the README limits;
  MODEL-AUDIT-2.md (the four federal lessons, per item)
  N1 and N2 fixed. Handover audit C's residual classes
  were fixed or carried at close-out: decimal-endpoint
  range labels canonicalized (divergences 4,309 to
  4,293); the own-text definition harvest class fixed
  (statute/02i18 terms 2 to 59) and definition references
  naming another instrument as the definition's home
  removed from the local class (definition faults 1,557
  to 1,132); the stale yblocksSkipped figure in
  MODEL-AUDIT-2.md corrected (38,529).
- Independent verifier: PASS on all 7 items. Recounts
  match exactly; all five fault and divergence files
  reproduced row for row; 4 shards re-checked solo,
  exit 0; golden 7 of 7 on the verifier's own run. One
  noted observation (not a blocker, judge ruling (b)):
  in statute/15g24 sch1 s. 38, one subdivision label of
  356 reads `ss:` in the cache where the verifier's
  parser reads `ss:(3)`; identities, counts, and fault
  lists are unaffected.
- Judge, fresh context: DONE. Units 1 to 6, 8, and 9
  PASS; unit 7 ruled PENDING-PUSH at judging time and
  completed by the push carrying the verdict in
  VERIFICATION.md, remote HEAD verified equal to local
  HEAD at push time.

## Fix cycles during generation

- Table text excluded from parsing: set fine and fee tables
  generated thousands of false references (one regulation,
  900950, showed 8,885 internal faults from its tables alone).
  The exclusion is stated in the README limits.
- Name index rebuilt: the first index registered each
  regulation's enabling-Act name under the regulation's own
  alias, which poisoned exact matches and dropped token keys
  on collision (the Municipal Act, 2001 fell out of the French
  index entirely), and the de-inversion of French catalogue
  names never fired because normalization stripped the closing
  parenthesis first. Fixed by registering statutes only and by
  de-inverting before the parenthesis is stripped. External
  faults fell from 12,153 to 6,934.
- Citation patterns extended in measured rounds, each driven
  by the precision sample's false positives: number-list
  citations ("sections 17 (36.2), (37) and (45) of the Act"),
  regulations cited by number, anaphoric citations ("that
  Act", "cette loi"), federal-book citations ("loi fédérale"),
  and a guard against building-code schedule division numbers
  ("Section 15.2-2"). Sample precision rose from about 91
  percent to 93.5 percent; the remaining false-positive
  classes are named in the README.
- Model audit fix cycle (Dec 8, 2026): the first model audit
  (MODEL-AUDIT.md, F1 to F13) found two critical parser bugs:
  French "-f" block classes were never recognised, and
  unclosed citation spans desynced the block parser and
  silently deleted sections. Both were fixed, along with the
  schedule-context failures (F4), the flat-label internal
  check (F5, replaced by the (context, label) pair check in
  the generator and in OnLaw/Basic.lean), the missing English
  federal subsection pattern (F6), the French short-form name
  gap (F8), phantom empty-label sections (F10), and the
  unmodelled subdivision classes (F11). The corpus was
  regenerated and the golden corpus built; findings that are
  properties of the source rather than bugs (F3, F7, F9, F12)
  are disclosed in the README limits.
- Federal-lessons cycle (Dec 8, 2026): combined and ranged
  labels are split in both languages (including the printed
  forms "97.-132.", "257.41 - 257. 43", comma pairs, and
  French "à" ranges); table references became their own
  class; block attribution rules were written (MODEL.md T1
  to T6); the French typographic apostrophe is normalized
  before pattern matching (it had silently disabled every
  French pattern containing "l'..."). A second precision
  sample on the final generator measured 97.0 percent.
- Kernel fix (Dec 8, 2026): the first full build failed on
  every shard because `String.splitOn` does not reduce in
  the kernel, so `decide` could not unfold the context
  extraction in `siteCtx`/`targetPair`. Both functions were
  rewritten over `List Char` with structural recursion; the
  data and the theorem statements did not change.
