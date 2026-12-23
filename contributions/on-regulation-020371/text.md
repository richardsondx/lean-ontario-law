# O. Reg. 371/02 · Toronto Land Use - Section 46.2 of the Act

**Text scope** — Ontario Regulation 371/02, TORONTO LAND USE - SECTION 46.2 OF THE ACT, under the Electricity Act, 1998, S.O. 1998, c. 15, Sched. A. Section 1, in English and in French. Nothing beyond that one section is in scope.

[Claim #1972](https://github.com/richardsondx/lean-canadian-law/issues/1972) · Registered block `on-regulation-020371` in [docs/claim-catalog.json](https://github.com/richardsondx/lean-canadian-law/blob/main/docs/claim-catalog.json) · Scope record [docs/scope-review.json](../../docs/scope-review.json) in this repository.

The catalogue entry at the time of claiming held holder `null`, draft `null`, missing `false`, requires `[]` and review `false`. No earlier central issue, regional issue or regional PR was found for this ID. The scope record gives status `needs-reading`. This review identifies the source for a later review. It encodes no rules and claims no acceptance.

## Pinned source

Ontario e-Laws is the official source of consolidated Ontario law under the Legislation Act, 2006. This repository was built from the e-Laws fetch taken on Dec 8, 2026, at a currency date of November 27, 2026 (see [REPRODUCE.md](../../REPRODUCE.md)).

- Scope record revision: `560dff10283443a7f5847fc14bda3a6a9c0ccd5e`, instrument `regulation/020371`, section `1` in both languages.
- English structural evidence: [Gen/en-regulations-02.lean](../../Gen/en-regulations-02.lean), chapter `regulation/020371`, title "TORONTO LAND USE - SECTION 46.2 OF THE ACT", section 1 only, with no subdivisions. The record carries one external reference, from section 1 to `statute/98e15`, the Electricity Act, 1998.
- French structural evidence: [Gen/fr-regulations-01.lean](../../Gen/fr-regulations-01.lean), chapter `reglement/020371`, title "UTILISATION DE BIENS-FONDS DE TORONTO - ARTICLE 46.2 DE LA LOI", section 1 only, with no subdivisions and the same single external reference, to `loi/98e15`.
- This block is not registered in the central `docs/steward-text.json` baseline list, so no deterministic Text receipt applies to it. The existing human approval path applies: a separate reviewer must approve the final head of this PR before merge.

## Current official text, checked Dec 23, 2026

- English: [O. Reg. 371/02 on e-Laws](https://www.ontario.ca/laws/regulation/020371)
- French: [Règl. de l'Ont. 371/02 on e-Laws](https://www.ontario.ca/lois/reglement/020371)

Both versions are in the consolidation period from February 8, 2017 to the e-Laws currency date. The legislative history lists one amending regulation only: 43/17, which is also named as the last amendment. The section list in the current text matches the pinned scope record exactly: section 1 only, in each language, with no subdivisions.

Fetch fingerprints for the e-Laws JSON documents retrieved on Dec 23, 2026, from `https://www.ontario.ca/laws/api/v2/legislation/en/doc-search/regulation/020371` and the matching French endpoint. These fingerprints record what was checked; they are not an official edition hash, and a later consolidation will change them.

- English JSON: `5a904ed4df6a85782477a69338a2252bd51c38b1018c6b87a64ea0bc5fbd40ae`
- French JSON: `2392e2cf613a7880fecb9418772514df01320d99977c7d981258c3196c9dc0e4`

© King's Printer for Ontario. This repository is not an official version. This record identifies and summarises the regulation; it is not a reproduction of the official text.

## Section index

| Section | Subject | What it does |
| --- | --- | --- |
| 1 | Fuel type | Prescribes natural gas as a type of fuel for the purpose of clause 46.2 (1) (a) of the Electricity Act, 1998. That clause sits in section 46.2 of the Act, the Toronto land use provision this regulation is named for. Citation: O. Reg. 371/02, s. 1. |

The French version carries the same single section and prescribes the same fuel, le gaz naturel, for the same clause, l'alinéa 46.2 (1) a) de la Loi. No divergence between the English and French section lists was found.

## Scope checks for the next reviewer

- This regulation does one thing only: it names natural gas as a prescribed fuel type for one clause of the Electricity Act, 1998. Section 46.2 of that Act, including what clause 46.2 (1) (a) does with a prescribed fuel type, is outside this Text scope. Do not read this record as a Toronto land use rule on its own.
- The regulation's title points at Toronto land use, and its parent Act is the Electricity Act, 1998. Both facts come from the official record: the e-Laws record names the Act as the Electricity Act, 1998, S.O. 1998, c. 15, Sched. A, and the structural records carry the same link as their one external reference.
- Section 1 has no subdivisions, no definitions and no internal references. Any Rules work is a single prescription, and its effect depends on the Act clause it feeds, which must be checked separately before any Rules draft relies on it.
- The consolidation has not changed since February 8, 2017, and 43/17 is the only entry in the legislative history. A new amending regulation, or a change to section 46.2 of the Act, is a scope change and needs a new Text check.

## Reproduction

1. Read the scope record for `on-regulation-020371` in [docs/scope-review.json](../../docs/scope-review.json) and confirm the revision, instrument and section lists above.
2. Check the two structural entries: search `020371` in [Gen/en-regulations-02.lean](../../Gen/en-regulations-02.lean) and in [Gen/fr-regulations-01.lean](../../Gen/fr-regulations-01.lean), and compare the section label and the single external reference to the Electricity Act, 1998.
3. Fetch the current official text from the two e-Laws API endpoints named above, run `shasum -a 256` on each file, and compare the section list, the consolidation period and the 43/17 history against this record. A different fingerprint with the same section list and history points to a metadata or consolidation change; a different section list is a scope change and needs a new review.
