# O. Reg. 552/06 · Appeal Body for Local Land Use Planning Matters

**Text scope** — Ontario Regulation 552/06, APPEAL BODY FOR LOCAL LAND USE PLANNING MATTERS, under the City of Toronto Act, 2006, S.O. 2006, c. 11, Sched. A. Sections 1, 2, 3 and 4, in English and in French. Nothing beyond those four sections is in scope.

[Claim #1934](https://github.com/richardsondx/lean-canadian-law/issues/1934) · Registered block `on-regulation-060552` in [docs/claim-catalog.json](https://github.com/richardsondx/lean-canadian-law/blob/main/docs/claim-catalog.json) · Scope record [docs/scope-review.json](../../docs/scope-review.json) in this repository.

The catalogue entry at the time of claiming held holder `null`, draft `null`, missing `false`, requires `[]` and review `false`. No earlier central issue, regional issue or regional PR was found for this ID. The scope record gives status `needs-reading`. This review identifies the source for a later review. It encodes no rules and claims no acceptance.

## Pinned source

Ontario e-Laws is the official source of consolidated Ontario law under the Legislation Act, 2006. This repository was built from the e-Laws fetch taken on Dec 8, 2026, at a currency date of November 27, 2026 (see [REPRODUCE.md](../../REPRODUCE.md)).

- Scope record revision: `560dff10283443a7f5847fc14bda3a6a9c0ccd5e`, instrument `regulation/060552`, sections `1, 2, 3, 4` in both languages.
- English structural evidence: [Gen/en-regulations-04.lean](../../Gen/en-regulations-04.lean), chapter `regulation/060552`, title "APPEAL BODY FOR LOCAL LAND USE PLANNING MATTERS", sections 1 to 4. Section 3 carries subsection (2). One internal reference is recorded: section 2 refers to section 1.
- French structural evidence: [Gen/fr-regulations-03.lean](../../Gen/fr-regulations-03.lean), chapter `reglement/060552`, title "ORGANISME D'APPEL POUR TRAITER DE QUESTIONS D'AMÉNAGEMENT DU TERRITOIRE À L'ÉCHELON LOCAL", sections 1 to 4, with the same section 3 structure and the same internal reference.
- This block is not registered in the central `docs/steward-text.json` baseline list, so no deterministic Text receipt applies to it. The existing human approval path applies: a separate reviewer must approve the final head of this PR before merge.

## Current official text, checked Dec 22, 2026

- English: [O. Reg. 552/06 on e-Laws](https://www.ontario.ca/laws/regulation/060552)
- French: [Règl. de l'Ont. 552/06 on e-Laws](https://www.ontario.ca/lois/reglement/060552)

Both versions are in the consolidation period from January 1, 2007, with no amendments. The section list in the current text matches the pinned scope record exactly: sections 1, 2, 3 and 4 in each language, with section 3 split into subsections (1) and (2).

Fetch fingerprints for the e-Laws JSON documents retrieved on Dec 22, 2026, from `https://www.ontario.ca/laws/api/v2/legislation/en/doc-search/regulation/060552` and the matching French endpoint. These fingerprints record what was checked; they are not an official edition hash, and a later consolidation will change them.

- English JSON: `b2548fb6d12f21593788235db0316623007bb502438ec52fbf4e6c6ca34deabe`
- French JSON: `0b908b97d4840227b2ab1effb6f60882dc1ba75516c697d5cd38578d85b4130d`

© King's Printer for Ontario. This repository is not an official version. This record identifies and summarises the regulation; it is not a reproduction of the official text.

## Section index

| Section | Subject | What it does |
| --- | --- | --- |
| 1 | Requirement for appeal body to establish rules | The appeal body shall establish rules of practice and procedure to govern its proceedings. The rules shall deal with, at minimum, the matters listed in Schedule 1. Citation: O. Reg. 552/06, s. 1. |
| 2 | Rules publicly available | The appeal body shall make the rules established under section 1 available to the public. Citation: O. Reg. 552/06, s. 2. |
| 3 | Annual report | Subsection (1) requires an annual report on the appeal body's operations, including audited financial statements. Subsection (2) requires the annual report to be made available to the public. Citations: O. Reg. 552/06, s. 3 (1) and (2). |
| 4 | Omitted | Marked "Omitted (provides for coming into force of provisions of this Regulation)" in the consolidation. No operative text is carried in the consolidated version. |

The French version carries the same four sections and the same subsection (2) in section 3. No divergence between the English and French section lists was found.

## Scope checks for the next reviewer

- Section 1 points outside the four sections, to Schedule 1. The schedule lists 19 matters the rules must deal with at minimum, from application of the rules, representatives and notice, timing, commencement, notice, documents and service, discovery, motions, settlement, summons, consolidated hearings, adjournments, mediation and pre-hearing conferences, to hearings, quorum and panels, expiry of a member's term, vacancies, and decisions and orders. The pinned structural record lists only sections 1 to 4, with no separate schedule entry, so a reviewer should not treat the schedule as a fifth section in this scope.
- This regulation is made under the City of Toronto Act, 2006. It sets duties for a local appeal body; it does not itself set the body's composition, jurisdiction or appeal rights. Those live in the Act, outside this Text scope.
- The consolidation has no amendments and a consolidation period from January 1, 2007. Any later amendment would change that note and would need a new Text check.
- Section 4 carries no operative consolidated text. Any Rules work that needs the original coming into force provision must go to the as-made version of the regulation, outside this consolidated scope.

## Reproduction

1. Read the scope record for `on-regulation-060552` in [docs/scope-review.json](../../docs/scope-review.json) and confirm the revision, instrument and section lists above.
2. Check the two structural entries: search `060552` in [Gen/en-regulations-04.lean](../../Gen/en-regulations-04.lean) and in [Gen/fr-regulations-03.lean](../../Gen/fr-regulations-03.lean), and compare the section labels and the section 3 subsection (2).
3. Fetch the current official text from the two e-Laws API endpoints named above, run `shasum -a 256` on each file, and compare the section list and the no-amendments consolidation note against this record. A different fingerprint with the same section list points to a metadata or consolidation change; a new amendment note is a scope change and needs a new review.
