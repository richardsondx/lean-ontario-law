/-
  Ontario Regulation 371/02, TORONTO LAND USE - SECTION 46.2 OF THE
  ACT, under the Electricity Act, 1998. Rules layer for block
  on-regulation-020371.

  Pinned scope: docs/scope-review.json in this repository, revision
  560dff10283443a7f5847fc14bda3a6a9c0ccd5e, instrument
  regulation/020371, section 1 only in English and in French, status
  needs-reading. Structural evidence: Gen/en-regulations-02.lean and
  Gen/fr-regulations-01.lean, each carrying section 1 only, with no
  subdivisions, and one external reference to the Electricity Act,
  1998 (statute/98e15).

  Source text fetched from e-Laws on Dec 23, 2026:
  English: https://www.ontario.ca/laws/api/v2/legislation/en/doc-search/regulation/020371
  JSON sha256 5a904ed4df6a85782477a69338a2252bd51c38b1018c6b87a64ea0bc5fbd40ae.
  French: https://www.ontario.ca/laws/api/v2/legislation/fr/doc-search/reglement/020371
  JSON sha256 2392e2cf613a7880fecb9418772514df01320d99977c7d981258c3196c9dc0e4.
  Consolidation period: from February 8, 2017. Last amendment: 43/17.
  Parent Act: Electricity Act, 1998, S.O. 1998, c. 15, Sched. A.

  Section 1, under the headnote "Fuel type", in full: "Natural gas is
  prescribed as a type of fuel for the purpose of clause 46.2 (1) (a)
  of the Act. O. Reg. 371/02, s. 1." The French, under the headnote
  "Type de combustible", in full: "Le gaz naturel est prescrit comme
  type de combustible pour l'application de l'alinéa 46.2 (1) a) de la
  Loi." The French prescribes the same fuel, natural gas, for the same
  clause. English and French agree; there is no divergence.

  What is modelled: the one operative prescription in section 1, that
  natural gas is a prescribed type of fuel for the purpose named in
  the section. That is the only rule this Regulation states.

  What is not modelled: section 46.2 of the Electricity Act, 1998
  itself, including what clause 46.2 (1) (a) does with a prescribed
  type of fuel. The clause is recorded below as data, exactly as
  section 1 names it; this file states no rule about the Act. Fuel
  types prescribed by any other instrument are also outside this
  model: a fuel that is not natural gas is "not prescribed" here only
  in the sense that this section does not prescribe it.
-/

namespace OnLaw.Reg020371Rules

/-- The pinned scope revision for on-regulation-020371, from docs/scope-review.json. -/
def scopeRevision : String :=
  "560dff10283443a7f5847fc14bda3a6a9c0ccd5e"

example : scopeRevision = "560dff10283443a7f5847fc14bda3a6a9c0ccd5e" := rfl

/-- SHA-256 of the English e-Laws JSON document fetched Dec 23, 2026. -/
def sourceHashEn : String :=
  "5a904ed4df6a85782477a69338a2252bd51c38b1018c6b87a64ea0bc5fbd40ae"

/-- SHA-256 of the French e-Laws JSON document fetched Dec 23, 2026. -/
def sourceHashFr : String :=
  "2392e2cf613a7880fecb9418772514df01320d99977c7d981258c3196c9dc0e4"

example : sourceHashEn = "5a904ed4df6a85782477a69338a2252bd51c38b1018c6b87a64ea0bc5fbd40ae" := rfl
example : sourceHashFr = "2392e2cf613a7880fecb9418772514df01320d99977c7d981258c3196c9dc0e4" := rfl

/-! ## The purpose named in section 1, as data

Section 1 prescribes the fuel "for the purpose of clause 46.2 (1) (a)
of the Act". The Act is the Electricity Act, 1998. The target is
recorded here as data, in the section's own words. What that clause
does with a prescribed type of fuel is stated by the Act, not by this
Regulation, and is not modelled in this file. -/

/-- The purpose named in section 1: a parent Act and one of its clauses. -/
structure PrescriptionTarget where
  act : String
  clause : String
  deriving DecidableEq, Repr

/-- The target section 1 names: clause 46.2 (1) (a) of the
    Electricity Act, 1998 (in French, l'alinéa 46.2 (1) a) de la Loi
    de 1998 sur l'électricité). -/
def sectionOneTarget : PrescriptionTarget :=
  ⟨"Electricity Act, 1998", "46.2 (1) (a)"⟩

example : sectionOneTarget.act = "Electricity Act, 1998" := rfl
example : sectionOneTarget.clause = "46.2 (1) (a)" := rfl

/-! ## Section 1: the one prescription

Section 1 names exactly one fuel: natural gas. The list below is the
whole prescription. The other constructors of `FuelType` are fuels
the section could have named and did not; they are in the model only
so the negative side of the prescription can be stated and decided. -/

/-- Types of fuel. Section 1 names `naturalGas` only. -/
inductive FuelType where
  | naturalGas
  | coal
  | oil
  | wood
  deriving DecidableEq, Repr

/-- Section 1: the types of fuel this Regulation prescribes for the
    purpose named in `sectionOneTarget`. The list has one entry. -/
def prescribedFuels : List FuelType :=
  [FuelType.naturalGas]

/-- A type of fuel is prescribed by section 1 exactly when it is on
    the section's list. -/
def prescribed (f : FuelType) : Prop :=
  f ∈ prescribedFuels

/-- Section 1 prescribes exactly one type of fuel. -/
example : prescribedFuels.length = 1 := rfl

/-- Section 1: natural gas is prescribed as a type of fuel for the
    purpose of clause 46.2 (1) (a) of the Act. -/
theorem natural_gas_prescribed : prescribed FuelType.naturalGas := by
  decide

/-- Natural gas, decided directly. -/
example : prescribed FuelType.naturalGas := by decide

/-- Section 1 does not prescribe coal. -/
theorem coal_not_prescribed : ¬ prescribed FuelType.coal := by
  decide

/-- Section 1 does not prescribe oil. -/
example : ¬ prescribed FuelType.oil := by decide

/-- Section 1 does not prescribe wood. -/
example : ¬ prescribed FuelType.wood := by decide

/-- Natural gas is the only fuel section 1 prescribes: any fuel this
    section prescribes is natural gas. -/
theorem only_natural_gas (f : FuelType) :
    prescribed f → f = FuelType.naturalGas := by
  intro h
  unfold prescribed prescribedFuels at h
  exact List.mem_singleton.mp h

/-- The prescription, stated both ways: a fuel is prescribed by
    section 1 if and only if it is natural gas. -/
theorem prescribed_iff (f : FuelType) :
    prescribed f ↔ f = FuelType.naturalGas := by
  unfold prescribed prescribedFuels
  exact List.mem_singleton

end OnLaw.Reg020371Rules
