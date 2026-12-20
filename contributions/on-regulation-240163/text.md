# O. Reg. 163/24 · Building Code

**Text scope** — Ontario Regulation 163/24, BUILDING CODE, under the Building Code Act, 1992, S.O. 1992, c. 23. Sections 1, 2, 3 and 4, in English and in French. Nothing beyond those four sections is in scope.

[Claim #1804](https://github.com/richardsondx/lean-canadian-law/issues/1804) · Registered block `on-regulation-240163` in [docs/claim-catalog.json](https://github.com/richardsondx/lean-canadian-law/blob/main/docs/claim-catalog.json) · Scope record [docs/scope-review.json](../../docs/scope-review.json) in this repository.

The catalogue entry at the time of claiming held holder `null`, draft `null`, missing `false`, requires `[]` and review `false`. No earlier central issue, regional issue or open regional PR was found for this ID. The scope record gives status `needs-reading`. This review identifies the source for a later review. It encodes no rules and claims no acceptance.

## Pinned source

Ontario e-Laws is the official source of consolidated Ontario law under the Legislation Act, 2006. This repository was built from the e-Laws fetch taken on Dec 8, 2026, at a currency date of November 27, 2026 (see [REPRODUCE.md](../../REPRODUCE.md)).

- Scope record revision: `560dff10283443a7f5847fc14bda3a6a9c0ccd5e`, instrument `regulation/240163`, sections `1, 2, 3, 4` in both languages.
- English structural evidence: [Gen/en-regulations-15.lean](../../Gen/en-regulations-15.lean), chapter `regulation/240163`, title "BUILDING CODE", sections 1 to 4. Section 2 carries clauses (a) and (b) and subsection (2).
- French structural evidence: [Gen/fr-regulations-13.lean](../../Gen/fr-regulations-13.lean), chapter `reglement/240163`, title "CODE DU BÂTIMENT", sections 1 to 4, with the same section 2 structure.
- This block is not registered in the central `docs/steward-text.json` baseline list, so no deterministic Text receipt applies to it. The existing human approval path applies: a separate reviewer must approve the final head of this PR before merge.

## Current official text, checked Dec 20, 2026

- English: [O. Reg. 163/24 on e-Laws](https://www.ontario.ca/laws/regulation/240163)
- French: [Règl. de l'Ont. 163/24 on e-Laws](https://www.ontario.ca/lois/reglement/240163)

Both versions are in the consolidation from October 2, 2026, last amendment 325/26. The section list in the current text matches the pinned scope record exactly: sections 1, 2, 3 and 4 in each language, with section 2 split into subsection (1), clauses (a) and (b), and subsection (2).

Fetch fingerprints for the e-Laws JSON documents retrieved on Dec 20, 2026, from `https://www.ontario.ca/laws/api/v2/legislation/en/doc-search/regulation/240163` and the matching French endpoint. These fingerprints record what was checked; they are not an official edition hash, and a later consolidation will change them.

- English JSON: `2ad4a1424f134a7499a384d41367c2eeaf6eb1c29da936f37bf3837d55f14dae`
- French JSON: `666c486b685ebf7bfe7a2360cfcf361d7c97d5ea7c6645f9d6d03c638a0e9e59`

© King's Printer for Ontario. This repository is not an official version. This record identifies and summarises the regulation; it is not a reproduction of the official text.

## Section index

| Section | Subject | What it does |
| --- | --- | --- |
| 1 | Building code | Adopts, together, the National Building Code of Canada 2020 (First Printing), CCBFC NRCC-CONST-56435E, issued by the Canadian Commission on Building and Fire Codes, and "Ontario Amendments to the National Building Code of Canada 2020", dated October 1, 2026 and issued by the Ministry of Municipal Affairs and Housing, as the building code. Citations: O. Reg. 247/25, s. 1; O. Reg. 110/26, s. 1; O. Reg. 119/26, s. 1; O. Reg. 242/26, s. 1; O. Reg. 325/26, s. 1. |
| 2 | Transition | Subsection (1) keeps O. Reg. 332/12, as it read on December 31, 2024, in force for construction with a permit issued on or before December 31, 2024, or with working drawings, plans and specifications substantially completed by that date and a permit application made on or before March 31, 2025. Subsection (2) limits that to construction commenced within six months after the permit is issued. Citations: O. Reg. 163/24, s. 2; O. Reg. 203/24, s. 2. |
| 3 | Omitted | Marked "Omitted (revokes other Regulations)" in the consolidation. No operative text is carried in the consolidated version. |
| 4 | Omitted | Marked "Omitted (provides for coming into force of provisions of this Regulation)" in the consolidation. No operative text is carried in the consolidated version. |

The French version carries the same four sections, the same transition dates, and the same amendment document date, 1 October 2026 (le 1er octobre 2026). No divergence between the English and French section lists was found.

## Scope checks for the next reviewer

- The regulation is the adopting instrument, not the code itself. Section 1 points outside this scope, to the National Building Code of Canada 2020 (First Printing) and to the Ontario Amendments document. Those two documents are not part of this Text scope, and the NBC Text blocks in the central repository (`nbc-part3-fire-protection`, `nbc-part9-spatial-separation`) cover a national baseline only. Check Ontario amendments separately before applying any NBC provision in Ontario.
- The amendment document is identified by its date in section 1. That date is the version marker for the Ontario layer: it has moved by amending regulations that change only that date (most recently 325/26, to October 1, 2026). A later date means a new consolidation and a new Text check for section 1.
- Section 2 is a closed transition. Its dates are all in 2024 and 2025, and subsection (2) adds a six month commencement limit. Do not read it as a general grandfathering rule for new construction.
- Sections 3 and 4 carry no operative consolidated text. Any Rules work that needs the revocation or the original coming into force provisions must go to the as-made version of the regulation, outside this consolidated scope.

## Reproduction

1. Read the scope record for `on-regulation-240163` in [docs/scope-review.json](../../docs/scope-review.json) and confirm the revision, instrument and section lists above.
2. Check the two structural entries: search `240163` in [Gen/en-regulations-15.lean](../../Gen/en-regulations-15.lean) and in [Gen/fr-regulations-13.lean](../../Gen/fr-regulations-13.lean), and compare the section labels and the section 2 subdivisions.
3. Fetch the current official text from the two e-Laws API endpoints named above, run `shasum -a 256` on each file, and compare the section list, the section 1 amendment document date, and the section 2 dates against this record. A different fingerprint with the same section list and dates points to a metadata or consolidation change; a different date in section 1 is a scope change and needs a new review.
