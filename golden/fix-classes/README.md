# Golden cases for the five reader-feedback fix classes (Dec 9, 2026)

Hand-written from the raw cached e-Laws HTML in `src-data/docs/`,
independently of the generator, as the test the generator fix for
the reader-feedback classes (review:
`~/workspace/ontario-reader-feedback-review-2026-12-09.md`, claims
1 and 3) must pass. Each file follows the corpus record shapes in
`../README.md`: a reference is `{"site", "kind", "target"}` for
internal, `{"site", "kind", "name"}` for external; every number in
a list is its own citation; a bare mention with no provision
number is not a reference.

## Why these files are scoped, and why they live in a subdirectory

The corpus format in `golden/*.json` is whole-instrument:
`tools/check-golden.py` globs `golden/*.json` and compares the
full section list and the full reference multiset of each
instrument. These cases are scoped to one citing provision (or,
where stated, to one citation form at one site), because the
citing instruments for classes 1 and 2 (Highway 407 Act, 1998;
the school-fees regulations, whose s. 3 alone has 275
subdivisions) cannot be hand-written whole at this size, and a
partial file dropped into `golden/` itself would fail the
existing check for hundreds of unrelated, unasserted rows.

So the files live in `golden/fix-classes/`, which the current
checker does not glob: the existing corpus still runs exactly as
before with

    python3 tools/check-golden.py

To check these cases, the generator author must either extend
`tools/check-golden.py` to compare, for each file here, the
generator's records at the named site against the file's
`references` array as a multiset (plus the `sections` entry where
one is given, and the `faultExpectation` field in the canary
file), or promote a case to a whole-instrument file in `golden/`
once the rest of that instrument has been hand-written. Each file
states its scope: "complete for the citing section" files assert
every reference in that section; "scoped" files assert only the
records their `scope` field names.

## The cases

- `class1-trailing-name-en-98h28-s56.json` — Class 1, trailing
  name: Highway 407 Act, 1998, s. 56 (1), "subsections 123 (1),
  128 (7) and 151 (2) of the «Highway Traffic Act»": 3 external
  records (Highway Traffic Act) at body:56, none internal.
  Complete for the section.
- `class2-lead-in-grant-regulation-en-150196-s3.json` — Class 2,
  lead-in: O. Reg. 196/15, s. 3 (3) para. 8 and s. 3 (4) para. 8,
  "the following provisions of the grant regulation" lists:
  16 external records (Ontario Regulation 195/15) at body:3,
  none internal with target 34. Scoped to the two lists.
- `class2-lead-in-grant-regulation-en-160216-s3.json` — Class 2
  twin in O. Reg. 216/16, s. 3: 16 external records (Ontario
  Regulation 215/16) at body:3. Scoped to the two lists. The
  review's third instance, O. Reg. 419/14, is not in the cached
  source (no regulation/140419 in the catalogue or docs), so no
  case could be written from raw source for it.
- `class3-defined-name-ade-regulation-en-150196-s1.json` —
  Class 3, defined name: "the A.D.E. regulation" in O. Reg.
  196/15, s. 1, defined there as Ontario Regulation 197/15:
  6 external records (Ontario Regulation 197/15) at body:1.
  Scoped to that form at that site.
- `class4-cited-document-compensation-directive-en-160485-s7.json`
  — Class 4, cited non-legislative document: the Treasury Board
  Compensation Directive in O. Reg. 485/16, s. 7: 35 external
  records named "Compensation Directive" at body:7, never
  internal, plus the section's 4 genuine internal records and
  3 enabling-Act records. Complete for the section.
- `class5-cross-context-en-90e02-sch1-s11.json` — Class 5,
  cross-context self-citation: Education Act, Schedule 1, s. 11
  citing "section 218 of this Act": 3 internal records with
  target written "body:218" (the format has no spelling for the
  body from inside a schedule; the file's notes state the
  choice), expected to resolve within the instrument with no
  fault, plus the section's 7 external «Municipal Elections
  Act, 1996» records. Complete for the section.
- `control-internal-en-160485-s5.json` — Negative control:
  O. Reg. 485/16, s. 5 (2), "reimbursement is provided under
  section 4": exactly 1 internal record, target 4, at body:5,
  and it must stay internal and keep resolving.
- `control-fault-canary-en-90e19-s179.json` — Negative control
  and canary: Environmental Protection Act, s. 179 (2) citing
  repealed s. 178 three times: 3 internal records, target 178,
  at body:179, with a `faultExpectation` field (on the
  `pairExpectation` precedent in `../en-90e02-pair.json`)
  stating they must remain internal faults after the fix.
