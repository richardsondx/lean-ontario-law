# O. Reg. 278/02 · Construction Financing

**Text scope** — Ontario Regulation 278/02, CONSTRUCTION FINANCING, under the Municipal Act, 2001, S.O. 2001, c. 25. Sections 1, 2, 3 and 4, in English and in French. Nothing beyond those four sections is in scope.

[Claim #1931](https://github.com/richardsondx/lean-canadian-law/issues/1931) · Registered block `on-regulation-020278` in [docs/claim-catalog.json](https://github.com/richardsondx/lean-canadian-law/blob/main/docs/claim-catalog.json) · Scope record [docs/scope-review.json](../../docs/scope-review.json) in this repository.

The catalogue entry at the time of claiming held holder `null`, draft `null`, missing `false`, requires `[]` and review `false`. No earlier central issue, regional issue or open regional PR was found for this ID. The scope record gives status `needs-reading`. This review identifies the source for a later review. It encodes no rules and claims no acceptance.

## Pinned source

Ontario e-Laws is the official source of consolidated Ontario law under the Legislation Act, 2006. This repository was built from the e-Laws fetch taken on Dec 8, 2026, at a currency date of November 27, 2026 (see [REPRODUCE.md](../../REPRODUCE.md)).

- Scope record revision: `560dff10283443a7f5847fc14bda3a6a9c0ccd5e`, instrument `regulation/020278`, sections `1, 2, 3, 4` in both languages.
- English structural evidence: [Gen/en-regulations-02.lean](../../Gen/en-regulations-02.lean), chapter `regulation/020278`, title "CONSTRUCTION FINANCING", sections 1 to 4. Section 2 carries subsection (2) and clauses (a) to (e). Section 3 carries subsection (2) and clauses (a) to (f).
- French structural evidence: [Gen/fr-regulations-01.lean](../../Gen/fr-regulations-01.lean), chapter `reglement/020278`, title "FINANCEMENT DE LA CONSTRUCTION", sections 1 to 4, with the same section 2 and 3 structure. The French structural record lists the clauses without letters; the counts match the English record, five in section 2 and six in section 3.
- This block is not registered in the central `docs/steward-text.json` baseline list, so no deterministic Text receipt applies to it. The existing human approval path applies: a separate reviewer must approve the final head of this PR before merge.

## Current official text, checked Dec 22, 2026

- English: [O. Reg. 278/02 on e-Laws](https://www.ontario.ca/laws/regulation/020278)
- French: [Règl. de l'Ont. 278/02 on e-Laws](https://www.ontario.ca/lois/reglement/020278)

Both versions are in the consolidation period from March 30, 2016 to the e-Laws currency date. The legislative history lists one amending regulation only: 76/16. The section list in the current text matches the pinned scope record exactly: sections 1, 2, 3 and 4 in each language, with section 2 split into subsections (1) and (2) with clauses (a) to (e), and section 3 split into subsections (1) and (2) with clauses (a) to (f).

Fetch fingerprints for the e-Laws JSON documents retrieved on Dec 22, 2026, from `https://www.ontario.ca/laws/api/v2/legislation/en/doc-search/regulation/020278` and the matching French endpoint. These fingerprints record what was checked; they are not an official edition hash, and a later consolidation will change them.

- English JSON: `9a74ccb42e36e9a7c5f11d56d4f692678e585fea9305248ccb9161dffb3881cb`
- French JSON: `9cf6be7329f2b8e11bf34f03b56d44e4367c9e98cb9c45daa3d720547b4c679b`

© King's Printer for Ontario. This repository is not an official version. This record identifies and summarises the regulation; it is not a reproduction of the official text.

## Section index

| Section | Subject | What it does |
| --- | --- | --- |
| 1 | Compliance with regulation | A municipality that passes a debenture by-law under clause 408 (4) (d) of the Municipal Act, 2001, providing that instalments of principal or interest, or both, are not payable during the period of construction of an undertaking for which the debt was incurred, shall do so only in accordance with this Regulation. Citation: O. Reg. 278/02, s. 1. |
| 2 | Statement of policies and goals | Subsection (1) requires council, before passing such a by-law, to adopt a statement of policies and goals related to construction financing. Subsection (2) lists what council shall consider: (a) fixed and estimated costs, (b) whether the proposed financing costs less than other available methods, (c) a detailed estimate of expected revenue from the undertaking once constructed, (d) risks if the undertaking is not constructed or completed in the estimated period, and (e) financial and other risks. Citations: O. Reg. 278/02, s. 2; O. Reg. 76/16, s. 1. |
| 3 | Report on outstanding debentures | Subsection (1) requires the treasurer, in any fiscal year in which the municipality has outstanding debentures under clause 408 (4) (d), to prepare and present a detailed report to council once in that year, or more often if council so provides. Subsection (2) lists the report contents, clauses (a) to (f): the estimated proportion of such debentures to total long-term debt and any change since the previous report, the treasurer's statement on compliance with the adopted statement, an update of the revenue estimate from clause 2 (2) (c), a record of repayment dates during construction, a statement of outstanding instalments due in each year, and any other information council requires or the treasurer thinks should be included. Citations: O. Reg. 278/02, s. 3; O. Reg. 76/16, s. 2. |
| 4 | Omitted | Marked "Omitted (provides for coming into force of provisions of this Regulation)" in the consolidation. No operative text is carried in the consolidated version. Citation: O. Reg. 278/02, s. 4. |

The French version carries the same four sections, the same clause 408 (4) (d) trigger, and the same lists in sections 2 and 3. No divergence between the English and French section lists was found.

## Scope checks for the next reviewer

- Every operative duty in this regulation is tied to one trigger: a debenture by-law under clause 408 (4) (d) of the Municipal Act, 2001, deferring principal or interest, or both, during construction. That Act provision is outside this Text scope. Do not read sections 1 to 3 as general municipal borrowing rules.
- Section 2 is a pre-condition step and section 3 is a yearly reporting step for the same debentures. A Rules draft must keep that order: the adopted statement in section 2 is the standard the treasurer reports against in clause 3 (2) (b), and clause 3 (2) (c) updates the estimate first made under clause 2 (2) (c).
- Section 4 carries no operative consolidated text. Any Rules work that needs the original coming into force provisions must go to the as-made version of the regulation, outside this consolidated scope.
- The consolidation has not changed since March 30, 2016, and 76/16 is the only entry in the legislative history. A new amending regulation, or a change to clause 408 (4) (d) in the Act, is a scope change and needs a new Text check.

## Reproduction

1. Read the scope record for `on-regulation-020278` in [docs/scope-review.json](../../docs/scope-review.json) and confirm the revision, instrument and section lists above.
2. Check the two structural entries: search `020278` in [Gen/en-regulations-02.lean](../../Gen/en-regulations-02.lean) and in [Gen/fr-regulations-01.lean](../../Gen/fr-regulations-01.lean), and compare the section labels and the section 2 and 3 subdivisions.
3. Fetch the current official text from the two e-Laws API endpoints named above, run `shasum -a 256` on each file, and compare the section list, the consolidation period and the 76/16 history against this record. A different fingerprint with the same section list and history points to a metadata or consolidation change; a different section list is a scope change and needs a new review.
