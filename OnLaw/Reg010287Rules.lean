/-
  Ontario Regulation 287/01, BUILDING SERVICES PROVIDERS, under the
  Employment Standards Act, 2000. Rules layer for block
  on-regulation-010287.

  Pinned scope: docs/scope-review.json in this repository, revision
  560dff10283443a7f5847fc14bda3a6a9c0ccd5e, instrument
  regulation/010287, sections 1, 2, 3, 4 and 5 in English and in
  French, status reviewed. Structural evidence: Gen/en-regulations-01.lean
  and Gen/fr-regulations-01.lean.

  Source text fetched from e-Laws on Dec 23, 2026:
  English: https://www.ontario.ca/laws/api/v2/legislation/en/doc-search/regulation/010287
  JSON sha256 6b02ca0630ea8d08ec7bcac30ba27a2efd4cb3198f84f20d3f51fbc8417f6f87.
  French: https://www.ontario.ca/laws/api/v2/legislation/fr/doc-search/reglement/010287
  JSON sha256 3c2e8b6ff717528556a9e22d81a72f772a71318dd050e6dfb3e640c68ff943f3.
  Consolidation period: from September 30, 2005. Last amendment: 533/05.
  Parent Act: Employment Standards Act, 2000, S.O. 2000, c. 41.

  What is modelled: section 1 (services prescribed as "building
  services"), section 2 (employees prescribed for clause 75 (4) (b) of
  the Act, the reasonableness circumstance in subsection 2 (2), the two
  window exclusions in subsections 2 (3) and 2 (4), and the
  "changeover date" definition), and section 3 (the information the
  owner or manager of premises must give under subsections 77 (1) and
  77 (2) of the Act, the variable-hours substitution in subsection
  3 (3), the two window exclusions in subsections 3 (4) and 3 (5), and
  the "request date" definition).

  What is not modelled: sections 4 and 5 carry no operative rule in
  either language. In English they are omitted (section 4 revoked other
  regulations, section 5 provided for coming into force; both are
  spent). The French text has no corresponding provision for sections
  4 and 5: it notes the French version was added after the English
  version was made and that the English provisions are spent. The model
  also does not decide anything under the Act itself; it states only
  what this Regulation prescribes.

  English and French agree in substance throughout sections 1 to 3.
  One wording difference, not a difference in substance: where the
  English of subsection 2 (2) says "the replaced provider", the French
  says "le premier fournisseur" (the first provider); both name the
  outgoing provider whose terms and conditions are the circumstance.
-/

namespace OnLaw.Reg010287Rules

/-- The pinned scope revision for on-regulation-010287, from docs/scope-review.json. -/
def scopeRevision : String :=
  "560dff10283443a7f5847fc14bda3a6a9c0ccd5e"

example : scopeRevision = "560dff10283443a7f5847fc14bda3a6a9c0ccd5e" := rfl

/-- SHA-256 of the English e-Laws JSON document fetched Dec 23, 2026. -/
def sourceHashEn : String :=
  "6b02ca0630ea8d08ec7bcac30ba27a2efd4cb3198f84f20d3f51fbc8417f6f87"

/-- SHA-256 of the French e-Laws JSON document fetched Dec 23, 2026. -/
def sourceHashFr : String :=
  "3c2e8b6ff717528556a9e22d81a72f772a71318dd050e6dfb3e640c68ff943f3"

example : sourceHashEn = "6b02ca0630ea8d08ec7bcac30ba27a2efd4cb3198f84f20d3f51fbc8417f6f87" := rfl
example : sourceHashFr = "3c2e8b6ff717528556a9e22d81a72f772a71318dd050e6dfb3e640c68ff943f3" := rfl

/-! ## Section 1: prescribed services for a building

Section 1 prescribes services as services for a building for the
purposes of the definition of "building services" in subsection 1 (1)
of the Act: services intended to relate only to the building and its
occupants and visitors with respect to a parking garage or parking
lot, or a concession stand, and property management services intended
to relate only to the building. The French text agrees. -/

/-- The three kinds of service section 1 lists. -/
inductive ServiceKind where
  | parkingGarageOrLot
  | concessionStand
  | propertyManagement
  deriving DecidableEq, Repr

/-- One service. `relatesOnlyToBuilding` records the section 1
    condition: the service is intended to relate only to the building
    (and, for the parking and concession kinds, its occupants and
    visitors). -/
structure ServiceFacts where
  kind : ServiceKind
  relatesOnlyToBuilding : Bool

/-- Section 1: a listed service that is intended to relate only to
    the building is prescribed as a service for a building. -/
def prescribedBuildingService (s : ServiceFacts) : Prop :=
  s.relatesOnlyToBuilding = true

/-- Parking garage or lot services, relating only to the building, are prescribed. -/
example : prescribedBuildingService ⟨ServiceKind.parkingGarageOrLot, true⟩ := rfl

/-- Concession stand services, relating only to the building, are prescribed. -/
example : prescribedBuildingService ⟨ServiceKind.concessionStand, true⟩ := rfl

/-- Property management services, relating only to the building, are prescribed. -/
example : prescribedBuildingService ⟨ServiceKind.propertyManagement, true⟩ := rfl

/-- A listed service that is not intended to relate only to the building
    is not prescribed by section 1, whichever kind it is. -/
theorem not_prescribed_when_not_only_building (s : ServiceFacts) :
    s.relatesOnlyToBuilding = false → ¬ prescribedBuildingService s := by
  intro h hp
  unfold prescribedBuildingService at hp
  rw [h] at hp
  exact Bool.noConfusion hp

/-! ## Section 2: prescribed employees

Subsection 2 (1) prescribes, for the purposes of clause 75 (4) (b) of
the Act, the employees with respect to whom a new provider is not
required to comply with Part XV (Termination and Severance of
Employment) of the Act. The four paragraphs are the four predicates
below. The French text agrees. -/

/--
  The facts this model checks for one employee at a changeover.

  `weeksAtPremisesInWindow` is the number of weeks the employee
  performed his or her job duties at the premises during the 26-week
  period before the changeover date, the period being calculated with
  the exclusions in subsections 2 (3) and 2 (4) (see
  `adjustedWindowWeeks`).
-/
structure EmployeeFacts where
  workIncludedServicesAtPremises : Bool
  primarilyAtPremisesLast13 : Bool
  activelyAtWorkImmediatelyBefore : Bool
  primarilyAtPremisesRecentActive13 : Bool
  weeksAtPremisesInWindow : Nat
  refusedOffer : Bool
  offerReasonable : Bool

/-- Paragraph 1 of subsection 2 (1): the employee's work, before the
    changeover date, included providing building services at the
    premises, but the employee did not perform his or her job duties
    primarily at those premises during the 13 weeks before the
    changeover date. -/
def para1Employee (f : EmployeeFacts) : Prop :=
  f.workIncludedServicesAtPremises = true ∧ f.primarilyAtPremisesLast13 = false

/-- Paragraph 2 of subsection 2 (1): the employee's work included
    providing building services at the premises, but the employee was
    not actively at work immediately before the changeover date and
    did not perform his or her job duties primarily at the premises
    during the most recent 13 weeks of active employment. -/
def para2Employee (f : EmployeeFacts) : Prop :=
  f.workIncludedServicesAtPremises = true ∧
  f.activelyAtWorkImmediatelyBefore = false ∧
  f.primarilyAtPremisesRecentActive13 = false

/-- Paragraph 3 of subsection 2 (1): the employee did not perform his
    or her job duties at the premises for at least 13 weeks during the
    26-week period before the changeover date. -/
def para3Employee (f : EmployeeFacts) : Prop :=
  f.weeksAtPremisesInWindow < 13

/-- Paragraph 4 of subsection 2 (1): the employee refuses an offer of
    employment with the new provider that is reasonable in the
    circumstances. -/
def para4Employee (f : EmployeeFacts) : Prop :=
  f.refusedOffer = true ∧ f.offerReasonable = true

/-- Subsection 2 (1): the employee is one of the prescribed employees
    when at least one of the four paragraphs applies. -/
def prescribedEmployee (f : EmployeeFacts) : Prop :=
  para1Employee f ∨ para2Employee f ∨ para3Employee f ∨ para4Employee f

/-- The outcome subsection 2 (1) states: with respect to a prescribed
    employee, a new provider is not required to comply with Part XV of
    the Act. -/
def partXVExempt (f : EmployeeFacts) : Prop :=
  prescribedEmployee f

/-- A paragraph 1 employee is prescribed, so Part XV does not bind the new provider. -/
theorem para1_partXVExempt (f : EmployeeFacts) (h : para1Employee f) :
    partXVExempt f := Or.inl h

/-- A paragraph 2 employee is prescribed, so Part XV does not bind the new provider. -/
theorem para2_partXVExempt (f : EmployeeFacts) (h : para2Employee f) :
    partXVExempt f := Or.inr (Or.inl h)

/-- A paragraph 3 employee is prescribed, so Part XV does not bind the new provider. -/
theorem para3_partXVExempt (f : EmployeeFacts) (h : para3Employee f) :
    partXVExempt f := Or.inr (Or.inr (Or.inl h))

/-- A paragraph 4 employee is prescribed, so Part XV does not bind the new provider. -/
theorem para4_partXVExempt (f : EmployeeFacts) (h : para4Employee f) :
    partXVExempt f := Or.inr (Or.inr (Or.inr h))

/-- When no paragraph applies, the employee is not prescribed by
    subsection 2 (1), so this Regulation gives the new provider no
    Part XV exemption for that employee. -/
theorem not_exempt_when_no_paragraph (f : EmployeeFacts) :
    ¬ para1Employee f → ¬ para2Employee f → ¬ para3Employee f → ¬ para4Employee f →
    ¬ partXVExempt f := by
  intro h1 h2 h3 h4 h
  unfold partXVExempt prescribedEmployee at h
  cases h with
  | inl hp => exact h1 hp
  | inr hr =>
    cases hr with
    | inl hp => exact h2 hp
    | inr hr =>
      cases hr with
      | inl hp => exact h3 hp
      | inr hp => exact h4 hp

/-- Refusing an offer that is not reasonable in the circumstances is
    not paragraph 4, however clear the refusal. -/
theorem refusal_of_unreasonable_offer_not_para4 (f : EmployeeFacts) :
    f.offerReasonable = false → ¬ para4Employee f := by
  intro h hr
  unfold para4Employee at hr
  rw [h] at hr
  exact Bool.noConfusion hr.2

/-- Working at the premises is a condition of paragraphs 1 and 2:
    an employee whose work did not include providing building services
    at the premises meets neither. -/
theorem no_services_at_premises_no_para1_para2 (f : EmployeeFacts) :
    f.workIncludedServicesAtPremises = false → ¬ para1Employee f ∧ ¬ para2Employee f := by
  intro h
  constructor
  · intro hp
    unfold para1Employee at hp
    rw [h] at hp
    exact Bool.noConfusion hp.1
  · intro hp
    unfold para2Employee at hp
    rw [h] at hp
    exact Bool.noConfusion hp.1

/-- Boundary: twelve weeks at the premises in the window is paragraph 3. -/
example : para3Employee ⟨true, true, true, true, 12, false, false⟩ := by decide

/-- Boundary: thirteen weeks at the premises in the window is not paragraph 3. -/
example : ¬ para3Employee ⟨true, true, true, true, 13, false, false⟩ := by decide

/-- A paragraph 1 employee: services at the premises, but not primarily
    there in the last 13 weeks. -/
example : prescribedEmployee ⟨true, false, true, true, 20, false, false⟩ :=
  Or.inl ⟨rfl, rfl⟩

/-- A paragraph 2 employee: services at the premises, not actively at
    work immediately before the changeover date, and not primarily
    there in the most recent 13 weeks of active employment. -/
example : prescribedEmployee ⟨true, true, false, false, 20, false, false⟩ :=
  Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)

/-- A paragraph 4 employee: refused a reasonable offer. -/
example : prescribedEmployee ⟨true, true, true, true, 20, true, true⟩ :=
  Or.inr (Or.inr (Or.inr ⟨rfl, rfl⟩))

/-- An employee attached to the premises on every measure, who refused
    no offer, is prescribed under no paragraph. -/
example : ¬ prescribedEmployee ⟨true, true, true, true, 20, false, false⟩ := by
  intro h
  unfold prescribedEmployee para1Employee para2Employee para3Employee para4Employee at h
  cases h with
  | inl h1 => exact Bool.noConfusion h1.2
  | inr h =>
    cases h with
    | inl h2 => exact Bool.noConfusion h2.2.1
    | inr h =>
      cases h with
      | inl h3 => exact (by decide : ¬ ((20 : Nat) < 13)) h3
      | inr h4 => exact Bool.noConfusion h4.1

/-! ## Subsections 2 (3) and 2 (4), and 3 (4) and 3 (5): the 26-week window

Subsection 2 (3): the 26-week period in paragraph 3 of subsection
2 (1) is calculated without including any period during which the
provision of building services at the premises was temporarily
discontinued. Subsection 2 (4): with respect to an employee's services
at the premises, that period is calculated without including any
period during which the employee was on a leave of absence under
Part XIV of the Act. Subsections 3 (4) and 3 (5) apply the same two
exclusions to the 26-week period in paragraph 7 of subsection 3 (1).
The French text agrees. -/

/-- The length of the 26-week window after the two exclusions, in
    weeks: the stated 26 weeks, less the weeks of temporary
    discontinuation, less the weeks of Part XIV leave. -/
def adjustedWindowWeeks (discontinuedWeeks leaveWeeks : Nat) : Nat :=
  26 - discontinuedWeeks - leaveWeeks

/-- No exclusions: the window is the full 26 weeks. -/
example : adjustedWindowWeeks 0 0 = 26 := rfl

/-- Two discontinued weeks and one leave week leave a 23-week window. -/
example : adjustedWindowWeeks 2 1 = 23 := rfl

/-- The exclusions never lengthen the window past 26 weeks. -/
theorem adjusted_window_le_26 (d l : Nat) : adjustedWindowWeeks d l ≤ 26 :=
  Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-! ## Subsection 2 (2): one circumstance for reasonableness

For the purposes of paragraph 4 of subsection 2 (1), if the new
provider requested information under subsection 77 (1) of the Act, the
terms and conditions of the employee's employment with the replaced
provider on the date of the request are one of the circumstances that
shall be taken into account in determining whether the offer is
reasonable. The French names the same provider as "le premier
fournisseur". -/

/-- A circumstance that can bear on whether an offer is reasonable. -/
inductive OfferCircumstance where
  | replacedProviderTermsAtRequestDate
  | otherCircumstances
  deriving DecidableEq, Repr

/-- Subsection 2 (2): whether a circumstance must be taken into
    account. The replaced provider's terms at the request date must be
    taken into account exactly when the new provider requested
    information under subsection 77 (1) of the Act; the Regulation
    names no condition on other circumstances. -/
def mustTakeIntoAccount (infoRequested : Bool) (c : OfferCircumstance) : Prop :=
  match c with
  | OfferCircumstance.replacedProviderTermsAtRequestDate => infoRequested = true
  | OfferCircumstance.otherCircumstances => True

/-- When information was requested, the replaced provider's terms at
    the request date must be taken into account. -/
theorem replaced_terms_mandatory_when_info_requested :
    mustTakeIntoAccount true OfferCircumstance.replacedProviderTermsAtRequestDate := rfl

/-- When no information was requested, subsection 2 (2) does not make
    those terms a mandatory circumstance. -/
theorem replaced_terms_not_mandatory_without_request :
    ¬ mustTakeIntoAccount false OfferCircumstance.replacedProviderTermsAtRequestDate := by
  intro h
  exact Bool.noConfusion h

/-! ## Subsection 2 (5): "changeover date"

"changeover date" means the day the new provider begins to provide
services at the premises. The French text agrees. -/

/-- The subsection 2 (5) definition of "changeover date". -/
def changeoverDateMeaning : String :=
  "the day the new provider begins to provide services at the premises"

example : changeoverDateMeaning =
  "the day the new provider begins to provide services at the premises" := rfl

/-! ## Section 3: information about employees

Subsection 3 (1): the information about each employee that the owner
or manager of premises shall give for the purposes of subsection
77 (1) of the Act is the eight items below. Subsection 3 (2): for the
purposes of subsection 77 (2) of the Act, the information is those
eight items plus the employee's name, residential address and
telephone number. The French text agrees. -/

/-- One item of employee information named in section 3. The first
    eight constructors are paragraphs 1 to 8 of subsection 3 (1), in
    order; the ninth is paragraph 2 of subsection 3 (2). -/
inductive InfoItem where
  | jobClassificationOrDescription
  | wageRateActuallyPaid
  | benefitsWithCostAndPeriod
  | regularDayWeekHours
  | hireDate
  | section10AttributedPeriod
  | weeksAtPremisesIn26Weeks
  | statementSection2Pattern
  | nameAddressTelephone
  deriving DecidableEq, Repr

/-- Subsection 3 (1): the eight items to give under subsection 77 (1)
    of the Act. In order: job classification or description; the wage
    rate actually paid; a description of benefits, including the cost
    of each benefit and the benefit period the cost relates to; the
    number of hours in a regular work day and a regular work week; the
    date the provider hired the employee; any period of employment
    attributed to the provider under section 10 of the Act; the number
    of weeks the employee worked at the premises during the 26 weeks
    before the request date; and a statement indicating whether the
    subsection 2 (1) paragraph 1 or paragraph 2 pattern (measured at
    the request date) applies to the employee. -/
def items77_1 : List InfoItem :=
  [InfoItem.jobClassificationOrDescription,
   InfoItem.wageRateActuallyPaid,
   InfoItem.benefitsWithCostAndPeriod,
   InfoItem.regularDayWeekHours,
   InfoItem.hireDate,
   InfoItem.section10AttributedPeriod,
   InfoItem.weeksAtPremisesIn26Weeks,
   InfoItem.statementSection2Pattern]

/-- Subsection 3 (2): the items to give under subsection 77 (2) of the
    Act are the subsection 3 (1) items plus the employee's name,
    residential address and telephone number. -/
def items77_2 : List InfoItem :=
  items77_1 ++ [InfoItem.nameAddressTelephone]

/-- The subsection 77 (1) list has exactly the eight items. -/
example : items77_1.length = 8 := rfl

/-- The subsection 77 (2) list has exactly nine items. -/
example : items77_2.length = 9 := rfl

/-- The subsection 77 (2) list is the subsection 77 (1) list with the
    identity item added, nothing else changed. -/
theorem items77_2_extends :
    items77_2 = items77_1 ++ [InfoItem.nameAddressTelephone] := rfl

/-- The wage rate actually paid is one of the subsection 77 (1) items. -/
example : InfoItem.wageRateActuallyPaid ∈ items77_1 := by decide

/-- The identity item is required under subsection 77 (2). -/
example : InfoItem.nameAddressTelephone ∈ items77_2 := by decide

/-- The identity item is not one of the subsection 77 (1) items:
    subsection 3 (1) does not require the employee's name, address or
    telephone number. -/
example : InfoItem.nameAddressTelephone ∉ items77_1 := by decide

/-! ## Subsection 3 (3): variable hours

If the employee's hours of work vary from week to week, paragraph 4 of
subsection 3 (1) does not apply and the owner or manager shall instead
provide the number of the employee's non-overtime hours for each week
that the employee worked during the 13 weeks before the request date.
The French text agrees. -/

/-- Whether one employee's hours of work vary from week to week. -/
structure HoursFacts where
  hoursVaryWeekToWeek : Bool

/-- Subsection 3 (3), first half: the regular day and week hours item
    (paragraph 4 of subsection 3 (1)) applies exactly when the hours
    do not vary from week to week. -/
def regularHoursItemApplies (h : HoursFacts) : Prop :=
  h.hoursVaryWeekToWeek = false

/-- Subsection 3 (3), second half: the substitute weekly non-overtime
    hours are required exactly when the hours vary from week to week. -/
def weeklyNonOvertimeHoursRequired (h : HoursFacts) : Prop :=
  h.hoursVaryWeekToWeek = true

/-- When hours vary, the regular hours item drops out and the weekly
    non-overtime hours take its place. -/
theorem vary_replaces_regular_item (h : HoursFacts) :
    h.hoursVaryWeekToWeek = true →
    ¬ regularHoursItemApplies h ∧ weeklyNonOvertimeHoursRequired h := by
  intro hv
  constructor
  · intro hr
    unfold regularHoursItemApplies at hr
    rw [hv] at hr
    exact Bool.noConfusion hr
  · exact hv

/-- When hours do not vary, the regular hours item applies and no
    substitute is required. -/
theorem steady_hours_keep_regular_item (h : HoursFacts) :
    h.hoursVaryWeekToWeek = false →
    regularHoursItemApplies h ∧ ¬ weeklyNonOvertimeHoursRequired h := by
  intro hv
  constructor
  · exact hv
  · intro hr
    unfold weeklyNonOvertimeHoursRequired at hr
    rw [hv] at hr
    exact Bool.noConfusion hr

/-- Varying hours: the substitute is required. -/
example : weeklyNonOvertimeHoursRequired ⟨true⟩ := rfl

/-- Varying hours: the regular hours item does not apply. -/
example : ¬ regularHoursItemApplies ⟨true⟩ := by
  intro h
  exact Bool.noConfusion h

/-! ## Subsection 3 (6): "request date"

"request date" means the date on which information is requested under
subsection 77 (1) or (2) of the Act, as the case may be. The French
text agrees. -/

/-- The subsection 3 (6) definition of "request date". -/
def requestDateMeaning : String :=
  "the date on which information is requested under subsection 77 (1) or (2) of the Act, as the case may be"

example : requestDateMeaning =
  "the date on which information is requested under subsection 77 (1) or (2) of the Act, as the case may be" := rfl

/-! ## Sections 4 and 5

No rules are encoded for sections 4 and 5. In English both are
omitted: section 4 revoked other regulations and section 5 provided
for the coming into force of provisions of this Regulation. The French
text carries no corresponding provision for either section and notes
that the French version was added after the English version was made
and that the English provisions are now spent. -/

end OnLaw.Reg010287Rules
