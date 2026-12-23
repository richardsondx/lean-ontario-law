/-
  Occupiers' Liability Act, R.S.O. 1990, c. O.2. Rules layer for
  block on-statute-90o02.

  Pinned scope: docs/scope-review.json in this repository, revision
  560dff10283443a7f5847fc14bda3a6a9c0ccd5e, instrument statute/90o02,
  sections 1, 2, 3, 4, 5, 6, 6.1, 7, 8, 9, 10 and 11 in English and
  in French, status needs-reading. Structural evidence:
  Gen/en-statutes-14.lean and Gen/fr-statutes-14.lean, each carrying
  the same twelve sections and the same four internal references
  (2 to 9, 4 to 3, 7 to 5, 7 to 6).

  Source text fetched from e-Laws on Dec 23, 2026:
  English: https://www.ontario.ca/laws/api/v2/legislation/en/doc-search/statute/90o02
  JSON sha256 414c205bff94521310359d9b324e5ecaad73abcb99455d6aa22fce2324f8b14e.
  French: https://www.ontario.ca/laws/api/v2/legislation/fr/doc-search/statute/90o02
  JSON sha256 7a38c2d60736081b8b5d7737eec96cb72830b4bc4e4d97357a9a8801f8ae6369.
  Consolidation period: from January 29, 2021. Legislative history:
  2016, c. 8, Sched. 3; 2019, c. 7, Sched. 17, s. 128; 2020, c. 33
  (last amendment).

  What is modelled: the operative rules of section 3 (the occupier's
  duty, its two danger sources, and its displacement by restriction),
  section 4 (risks willingly assumed, the residual duty, the criminal
  activity and listed-premises deeming rules, the fee carve-outs in
  subsection 4 (3.1), and the subsection 4 (4) premises list),
  section 5 (the bar on restricting the duty by a contract the person
  owed is not a party to, the contract and faulty-work rule, and the
  duty to take reasonable steps to inform), section 6 (independent
  contractor protection and its extension to all occupiers),
  section 6.1 (the 60-day written notice bar for snow or ice personal
  injury, the forwarding duties, and the death, excuse and
  notice-to-one exceptions), section 7 (the contract-date application
  rule), section 8 (the landlord's duty and the section's own
  application rule), section 10 (the Crown rule and the public
  highway and road exception), and section 11 (causes of action
  arising before September 8, 1980). Section 1's "occupier" test is
  encoded as a predicate; the "premises" components are recorded as
  data.

  What is not modelled: sections 2 and 9 carry no decidable rule of
  their own; they are recorded below as notes (section 2 puts this
  Act in place of the common law rules, subject to section 9;
  section 9 preserves higher obligations, the employer and employee
  relationship, and the application of the Negligence Act).
  Subsection 6 (3) is likewise a preservation note. The content of
  "such care as in all the circumstances of the case is reasonable"
  in subsection 3 (1) is carried as a fact input, not decided here:
  subsection 3 (2) lists no factors, it states that the duty applies
  whether the danger is caused by the condition of the premises or
  by an activity carried on on the premises. The Acts this Act points
  to (the Trespass to Property Act in clause 4 (3) (a), the
  Innkeepers Act and the Negligence Act in section 9, and the Crown
  Liability and Proceedings Act, 2019 in subsection 10 (1)) are named
  only; their content is outside this block. The judge's findings in
  subsection 6.1 (6) are carried as fact inputs.

  English and French agree in substance in every section. One wording
  note, not a difference in substance: subsection 6.1 (7) in French
  says the bar no longer applies "si l'avis est fourni conformément
  à ce paragraphe aux personnes énumérées au paragraphe (2)", where
  the English says notice given "to any person listed in subsection
  (2)"; subsection 6.1 (1) in French requires notice "à au moins une
  de ces personnes" (at least one of those persons), matching the
  English, and the model follows subsection (1).
-/

namespace OnLaw.OLA90Rules

/-- The pinned scope revision for on-statute-90o02, from docs/scope-review.json. -/
def scopeRevision : String :=
  "560dff10283443a7f5847fc14bda3a6a9c0ccd5e"

example : scopeRevision = "560dff10283443a7f5847fc14bda3a6a9c0ccd5e" := rfl

/-- SHA-256 of the English e-Laws JSON document fetched Dec 23, 2026. -/
def sourceHashEn : String :=
  "414c205bff94521310359d9b324e5ecaad73abcb99455d6aa22fce2324f8b14e"

/-- SHA-256 of the French e-Laws JSON document fetched Dec 23, 2026. -/
def sourceHashFr : String :=
  "7a38c2d60736081b8b5d7737eec96cb72830b4bc4e4d97357a9a8801f8ae6369"

example : sourceHashEn = "414c205bff94521310359d9b324e5ecaad73abcb99455d6aa22fce2324f8b14e" := rfl
example : sourceHashFr = "7a38c2d60736081b8b5d7737eec96cb72830b4bc4e4d97357a9a8801f8ae6369" := rfl

/-- The date sections 7 and 11 both turn on, in YYYYMMDD form:
    the 8th day of September, 1980. -/
def cutoffDate : Nat := 19800908

example : cutoffDate = 19800908 := rfl

/-! ## Section 1: definitions

"occupier" includes (a) a person who is in physical possession of
premises, or (b) a person who has responsibility for and control
over the condition of premises or the activities there carried on,
or control over persons allowed to enter the premises, despite the
fact that there is more than one occupier of the same premises.
"premises" means lands and structures, or either of them, and
includes (a) water, (b) ships and vessels, (c) trailers and portable
structures designed or used for residence, business or shelter, and
(d) trains, railway cars, vehicles and aircraft, except while in
operation. The French text agrees ("occupant", "lieux"). -/

/-- The section 1 definition of "occupier", as data. -/
def occupierDefinition : String :=
  "a person in physical possession of premises, or a person who has responsibility for and control over the condition of premises or the activities there carried on, or control over persons allowed to enter the premises; there may be more than one occupier of the same premises"

example : occupierDefinition =
  "a person in physical possession of premises, or a person who has responsibility for and control over the condition of premises or the activities there carried on, or control over persons allowed to enter the premises; there may be more than one occupier of the same premises" := rfl

/-- The two ways a person is an occupier under section 1. -/
structure OccupierFacts where
  inPhysicalPossession : Bool
  hasResponsibilityAndControl : Bool

/-- Section 1: a person is an occupier if either limb holds. -/
def isOccupier (f : OccupierFacts) : Prop :=
  f.inPhysicalPossession = true ∨ f.hasResponsibilityAndControl = true

/-- Physical possession alone makes an occupier. -/
theorem possession_makes_occupier (f : OccupierFacts) :
    f.inPhysicalPossession = true → isOccupier f := fun h => Or.inl h

/-- Responsibility for and control alone makes an occupier. -/
theorem control_makes_occupier (f : OccupierFacts) :
    f.hasResponsibilityAndControl = true → isOccupier f := fun h => Or.inr h

/-- Neither limb, no occupier under section 1. -/
theorem neither_limb_no_occupier (f : OccupierFacts) :
    f.inPhysicalPossession = false → f.hasResponsibilityAndControl = false →
    ¬ isOccupier f := by
  intro h1 h2 h
  unfold isOccupier at h
  cases h with
  | inl hp => rw [h1] at hp; exact Bool.noConfusion hp
  | inr hc => rw [h2] at hc; exact Bool.noConfusion hc

/-- Possession only: an occupier. -/
example : isOccupier ⟨true, false⟩ := Or.inl rfl

/-- Control only: an occupier. -/
example : isOccupier ⟨false, true⟩ := Or.inr rfl

/-- Neither: not an occupier. -/
example : ¬ isOccupier ⟨false, false⟩ :=
  neither_limb_no_occupier _ rfl rfl

/-- What "premises" means and includes under section 1: lands and
    structures, and the four included items. The last item counts
    only except while in operation; the name carries that limit. -/
inductive PremisesComponent where
  | lands
  | structures
  | water
  | shipsAndVessels
  | trailersAndPortableStructures
  | trainsRailwayCarsVehiclesAndAircraftExceptWhileInOperation
  deriving DecidableEq, Repr

/-- Section 1: the components of "premises". -/
def premisesComponents : List PremisesComponent :=
  [PremisesComponent.lands,
   PremisesComponent.structures,
   PremisesComponent.water,
   PremisesComponent.shipsAndVessels,
   PremisesComponent.trailersAndPortableStructures,
   PremisesComponent.trainsRailwayCarsVehiclesAndAircraftExceptWhileInOperation]

/-- Two base components and four included items: six in all. -/
example : premisesComponents.length = 6 := rfl

/-- Water is within "premises". -/
example : PremisesComponent.water ∈ premisesComponents := by decide

/-- Trailers and portable structures are within "premises". -/
example : PremisesComponent.trailersAndPortableStructures ∈ premisesComponents := by decide

/-! ## Section 2: common law duty of care superseded

Subject to section 9, this Act applies in place of the rules of the
common law that determine the care that the occupier of premises at
common law is required to show. The section states a replacement,
not a decidable rule; it is recorded as data. The French text
agrees. -/

/-- The section 2 replacement, as data. -/
def section2Note : String :=
  "subject to section 9, this Act applies in place of the rules of the common law that determine the care that the occupier of premises at common law is required to show"

example : section2Note =
  "subject to section 9, this Act applies in place of the rules of the common law that determine the care that the occupier of premises at common law is required to show" := rfl

/-! ## Section 3: the occupier's duty

Subsection 3 (1): an occupier of premises owes a duty to take such
care as in all the circumstances of the case is reasonable to see
that persons entering on the premises, and the property brought on
the premises by those persons, are reasonably safe while on the
premises. Subsection 3 (2): the duty applies whether the danger is
caused by the condition of the premises or by an activity carried on
on the premises. Subsection 3 (3): the duty applies except in so far
as the occupier is free to and does restrict, modify or exclude the
occupier's duty. The French text agrees. -/

/-- The two danger sources subsection 3 (2) names. -/
inductive DangerSource where
  | conditionOfPremises
  | activityOnPremises
  deriving DecidableEq, Repr

/-- Subsection 3 (2): the duty applies to a danger from either source. -/
def dutyAppliesToSource (s : DangerSource) : Bool :=
  match s with
  | DangerSource.conditionOfPremises => true
  | DangerSource.activityOnPremises => true

/-- A danger from the condition of the premises is covered. -/
example : dutyAppliesToSource DangerSource.conditionOfPremises = true := rfl

/-- A danger from an activity on the premises is covered. -/
example : dutyAppliesToSource DangerSource.activityOnPremises = true := rfl

/-- Subsection 3 (2): every named source is covered. -/
theorem duty_covers_both_sources (s : DangerSource) :
    dutyAppliesToSource s = true := by
  cases s with
  | conditionOfPremises => rfl
  | activityOnPremises => rfl

/--
  The facts this model checks for the section 3 duty.

  `tookReasonableCare` carries the subsection 3 (1) standard as a
  fact input: whether the care taken was the care that is reasonable
  in all the circumstances. `freeToRestrict` and `didRestrict` are
  the two subsection 3 (3) conditions: the occupier is free to
  restrict, modify or exclude the duty, and does so.
-/
structure DutyFacts where
  freeToRestrict : Bool
  didRestrict : Bool
  tookReasonableCare : Bool

/-- Subsection 3 (3): the duty is displaced exactly where the
    occupier is free to restrict, modify or exclude it, and does. -/
def section3DutyDisplaced (f : DutyFacts) : Prop :=
  f.freeToRestrict = true ∧ f.didRestrict = true

/-- The section 3 duty applies where it is not displaced. -/
def section3DutyApplies (f : DutyFacts) : Prop :=
  ¬ section3DutyDisplaced f

/-- An occupier who is not free to restrict the duty stays under it. -/
theorem duty_applies_when_not_free (f : DutyFacts) :
    f.freeToRestrict = false → section3DutyApplies f := by
  intro hf h
  unfold section3DutyDisplaced at h
  rw [hf] at h
  exact Bool.noConfusion h.1

/-- An occupier who is free to restrict the duty, but does not, stays under it. -/
theorem duty_applies_when_no_restriction (f : DutyFacts) :
    f.didRestrict = false → section3DutyApplies f := by
  intro hf h
  unfold section3DutyDisplaced at h
  rw [hf] at h
  exact Bool.noConfusion h.2

/-- Free to restrict, and does restrict: the duty is displaced to that extent. -/
theorem duty_displaced_when_free_and_restricted (f : DutyFacts) :
    f.freeToRestrict = true → f.didRestrict = true →
    ¬ section3DutyApplies f := by
  intro h1 h2 h
  exact h ⟨h1, h2⟩

/-- Subsection 3 (1): the duty is breached where it applies and the
    occupier did not take the reasonable care it requires. Section 5
    speaks of "liability for breach" of this duty. -/
def dutyBreached (f : DutyFacts) : Prop :=
  section3DutyApplies f ∧ f.tookReasonableCare = false

/-- Duty applies, no reasonable care taken: breach. -/
example : dutyBreached ⟨false, false, false⟩ :=
  ⟨duty_applies_when_not_free _ rfl, rfl⟩

/-- Duty applies, reasonable care taken: no breach. -/
example : ¬ dutyBreached ⟨false, false, true⟩ := by
  intro h
  exact Bool.noConfusion h.2

/-- Free to restrict and did restrict, with no care taken: the duty
    is displaced, so there is no breach of it under section 3. -/
example : ¬ dutyBreached ⟨true, true, false⟩ := by
  intro h
  exact duty_displaced_when_free_and_restricted _ rfl rfl h.1

/-! ## Section 4: risks willingly assumed

Subsection 4 (1): the duty of care provided for in subsection 3 (1)
does not apply in respect of risks willingly assumed by the person
who enters on the premises, but in that case the occupier owes a
duty to the person to not create a danger with the deliberate intent
of doing harm or damage to the person or his or her property and to
not act with reckless disregard of the presence of the person or his
or her property.

Subsection 4 (2): a person who is on premises with the intention of
committing, or in the commission of, a criminal act shall be deemed
to have willingly assumed all risks and is subject to the duty of
care set out in subsection (1).

Subsection 4 (3): a person who enters premises described in
subsection (4) shall be deemed to have willingly assumed all risks
and is subject to the duty of care set out in subsection (1),
(a) where the entry is prohibited under the Trespass to Property
Act; (b) where the occupier has posted no notice in respect of entry
and has not otherwise expressly permitted entry; or (c) where the
entry is for the purpose of a recreational activity and (i) no fee
is paid for the entry or activity of the person, other than a
benefit or payment received from a government or government agency
or a non-profit recreation club or association, and (ii) the person
is not being provided with living accommodation by the occupier.

Subsection 4 (3.1): for greater certainty, the following do not
constitute a fee for entry or activity of the person for the
purposes of subclause (3) (c) (i): 1. a fee charged for a purpose
incidental to the entry or activity, such as for parking; 2. the
receipt by a non-profit recreation club or association of a benefit
or payment from or under the authority of a government or government
agency.

Subsection 4 (4) lists the premises subsection (3) refers to; the
list is encoded after the deeming rules below. The French text
agrees throughout section 4. -/

/--
  The facts this model checks for one entrant and one entry.

  `entryFeePaid` records a fee for the entry or activity of the
  person in the sense of clause 4 (3) (c) (i): a payment that the
  clause itself, or subsection 4 (3.1), treats as not a fee (see
  `countsAsFee`) is recorded here as no fee.
-/
structure EntrantFacts where
  actualWilling : Bool
  criminalIntent : Bool
  inCommission : Bool
  onListedPremises : Bool
  entryProhibitedUnderTPA : Bool
  noNoticePosted : Bool
  expresslyPermitted : Bool
  recreationalPurpose : Bool
  entryFeePaid : Bool
  livingAccommodationProvided : Bool

/-- Clause 4 (3) (a): entry onto listed premises, prohibited under
    the Trespass to Property Act. -/
def routeA (f : EntrantFacts) : Prop :=
  f.onListedPremises = true ∧ f.entryProhibitedUnderTPA = true

/-- Clause 4 (3) (b): entry onto listed premises, where the occupier
    has posted no notice in respect of entry and has not otherwise
    expressly permitted entry. -/
def routeB (f : EntrantFacts) : Prop :=
  f.onListedPremises = true ∧ f.noNoticePosted = true ∧
  f.expresslyPermitted = false

/-- Clause 4 (3) (c): entry onto listed premises for the purpose of
    a recreational activity, with no fee paid for the entry or
    activity (subclause (i), with subsection 4 (3.1)) and no living
    accommodation provided by the occupier (subclause (ii)). -/
def routeC (f : EntrantFacts) : Prop :=
  f.onListedPremises = true ∧ f.recreationalPurpose = true ∧
  f.entryFeePaid = false ∧ f.livingAccommodationProvided = false

/-- Subsection 4 (3): deemed willing assumption by any of the three routes. -/
def deemedBySubsection3 (f : EntrantFacts) : Prop :=
  routeA f ∨ routeB f ∨ routeC f

/-- Subsection 4 (2): a person on the premises with the intention of
    committing, or in the commission of, a criminal act is deemed to
    have willingly assumed all risks. -/
def deemedBySubsection2 (f : EntrantFacts) : Prop :=
  f.criminalIntent = true ∨ f.inCommission = true

/-- Section 4: the risks are willingly assumed where the entrant
    actually willingly assumed them, or is deemed to have done so
    under subsection (2) or subsection (3). -/
def willinglyAssumedRisk (f : EntrantFacts) : Prop :=
  f.actualWilling = true ∨ deemedBySubsection2 f ∨ deemedBySubsection3 f

/-- Subsection 4 (1): the subsection 3 (1) duty applies in respect of
    a risk except where the risk was willingly assumed. -/
def section3DutyAppliesInRespect (f : EntrantFacts) : Prop :=
  ¬ willinglyAssumedRisk f

/-- The occupier's conduct, for the residual duty in subsection 4 (1). -/
structure OccupierConduct where
  deliberateIntentToHarm : Bool
  recklessDisregard : Bool

/-- Subsection 4 (1), second half: where the risk was willingly
    assumed, the occupier still owes the entrant a duty to not create
    a danger with the deliberate intent of doing harm or damage, and
    to not act with reckless disregard of the entrant's presence.
    This is that duty, breached. -/
def residualDutyBreached (f : EntrantFacts) (c : OccupierConduct) : Prop :=
  willinglyAssumedRisk f ∧
  (c.deliberateIntentToHarm = true ∨ c.recklessDisregard = true)

/-- A clause (a) entrant is deemed to have willingly assumed all risks. -/
theorem routeA_deemed (f : EntrantFacts) :
    routeA f → willinglyAssumedRisk f := fun h => Or.inr (Or.inr (Or.inl h))

/-- A clause (b) entrant is deemed to have willingly assumed all risks. -/
theorem routeB_deemed (f : EntrantFacts) :
    routeB f → willinglyAssumedRisk f := fun h => Or.inr (Or.inr (Or.inr (Or.inl h)))

/-- A clause (c) entrant is deemed to have willingly assumed all risks. -/
theorem routeC_deemed (f : EntrantFacts) :
    routeC f → willinglyAssumedRisk f := fun h => Or.inr (Or.inr (Or.inr (Or.inr h)))

/-- An entrant on the premises with the intention of committing a
    criminal act is deemed to have willingly assumed all risks. -/
theorem criminal_intent_deemed (f : EntrantFacts) :
    f.criminalIntent = true → willinglyAssumedRisk f :=
  fun h => Or.inr (Or.inl (Or.inl h))

/-- An entrant in the commission of a criminal act is deemed to have
    willingly assumed all risks. -/
theorem criminal_commission_deemed (f : EntrantFacts) :
    f.inCommission = true → willinglyAssumedRisk f :=
  fun h => Or.inr (Or.inl (Or.inr h))

/-- Clause (c) fails where a fee is paid for the entry or activity:
    subclause (i) is not met. -/
theorem routeC_fails_when_fee_paid (f : EntrantFacts) :
    f.entryFeePaid = true → ¬ routeC f := by
  intro hf h
  unfold routeC at h
  rw [hf] at h
  exact Bool.noConfusion h.2.2.1

/-- Clause (c) fails where the occupier provides the entrant with
    living accommodation: subclause (ii) is not met. -/
theorem routeC_fails_when_accommodation_provided (f : EntrantFacts) :
    f.livingAccommodationProvided = true → ¬ routeC f := by
  intro hf h
  unfold routeC at h
  rw [hf] at h
  exact Bool.noConfusion h.2.2.2

/-- Clause (b) fails where the occupier has expressly permitted entry. -/
theorem routeB_fails_when_expressly_permitted (f : EntrantFacts) :
    f.expresslyPermitted = true → ¬ routeB f := by
  intro hf h
  unfold routeB at h
  rw [hf] at h
  exact Bool.noConfusion h.2.2

/-- Clause (b) fails where the occupier has posted a notice in respect of entry. -/
theorem routeB_fails_when_notice_posted (f : EntrantFacts) :
    f.noNoticePosted = false → ¬ routeB f := by
  intro hf h
  unfold routeB at h
  rw [hf] at h
  exact Bool.noConfusion h.2.1

/-- Every clause of subsection (3) requires listed premises: an
    entrant not on listed premises is deemed by none of them. -/
theorem no_route_when_not_listed (f : EntrantFacts) :
    f.onListedPremises = false → ¬ deemedBySubsection3 f := by
  intro hf h
  unfold deemedBySubsection3 routeA routeB routeC at h
  rw [hf] at h
  cases h with
  | inl ha => exact Bool.noConfusion ha.1
  | inr h =>
    cases h with
    | inl hb => exact Bool.noConfusion hb.1
    | inr hc => exact Bool.noConfusion hc.1

/-- Where the risk was willingly assumed and the occupier created a
    danger with deliberate intent to harm, the residual duty in
    subsection 4 (1) is breached. -/
theorem residual_breached_by_intent (f : EntrantFacts) (c : OccupierConduct) :
    willinglyAssumedRisk f → c.deliberateIntentToHarm = true →
    residualDutyBreached f c := fun hw hi => ⟨hw, Or.inl hi⟩

/-- Where the risk was willingly assumed and the occupier acted with
    reckless disregard, the residual duty is breached. -/
theorem residual_breached_by_recklessness (f : EntrantFacts) (c : OccupierConduct) :
    willinglyAssumedRisk f → c.recklessDisregard = true →
    residualDutyBreached f c := fun hw hr => ⟨hw, Or.inr hr⟩

/-- Where the occupier neither intended harm nor acted with reckless
    disregard, the residual duty is not breached, however the risk
    came to be willingly assumed. -/
theorem residual_not_breached_without_intent_or_recklessness
    (f : EntrantFacts) (c : OccupierConduct) :
    c.deliberateIntentToHarm = false → c.recklessDisregard = false →
    ¬ residualDutyBreached f c := by
  intro hi hr h
  unfold residualDutyBreached at h
  cases h.2 with
  | inl hdi => rw [hi] at hdi; exact Bool.noConfusion hdi
  | inr hdr => rw [hr] at hdr; exact Bool.noConfusion hdr

/-- A clause (a) entry: listed premises, entry prohibited under the
    Trespass to Property Act. Deemed. -/
example : willinglyAssumedRisk ⟨false, false, false, true, true, false, false, false, false, false⟩ :=
  Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩))

/-- A clause (b) entry: listed premises, no notice posted, entry not
    expressly permitted. Deemed. -/
example : willinglyAssumedRisk ⟨false, false, false, true, false, true, false, false, false, false⟩ :=
  Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)))

/-- A clause (c) entry: listed premises, recreational purpose, no
    fee, no living accommodation provided. Deemed. -/
example : willinglyAssumedRisk ⟨false, false, false, true, false, false, false, true, false, false⟩ :=
  Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl, rfl, rfl, rfl⟩)))

/-- The same clause (c) entry, but with a fee paid for the entry:
    clause (c) does not deem the risk assumed. -/
example : ¬ routeC ⟨false, false, false, true, false, false, false, true, true, false⟩ :=
  routeC_fails_when_fee_paid _ rfl

/-- The same clause (c) entry, but with living accommodation
    provided by the occupier: clause (c) does not deem. -/
example : ¬ routeC ⟨false, false, false, true, false, false, false, true, false, true⟩ :=
  routeC_fails_when_accommodation_provided _ rfl

/-- An entrant intending a criminal act is deemed, on any premises. -/
example : willinglyAssumedRisk ⟨false, true, false, false, false, false, false, false, false, false⟩ :=
  Or.inr (Or.inl (Or.inl rfl))

/-- An ordinary entrant: nothing actual, criminal or listed. The
    risk is not willingly assumed, actually or by deeming. -/
example : ¬ willinglyAssumedRisk ⟨false, false, false, false, false, false, false, false, false, false⟩ := by
  intro h
  unfold willinglyAssumedRisk deemedBySubsection2 deemedBySubsection3 routeA routeB routeC at h
  cases h with
  | inl h1 => exact Bool.noConfusion h1
  | inr h =>
    cases h with
    | inl h2 =>
      cases h2 with
      | inl hi => exact Bool.noConfusion hi
      | inr hc => exact Bool.noConfusion hc
    | inr h3 =>
      cases h3 with
      | inl ha => exact Bool.noConfusion ha.1
      | inr h =>
        cases h with
        | inl hb => exact Bool.noConfusion hb.1
        | inr hc => exact Bool.noConfusion hc.1

/-- For that ordinary entrant, the subsection 3 (1) duty applies in
    respect of the risk: subsection 4 (1) removes nothing. -/
example : section3DutyAppliesInRespect ⟨false, false, false, false, false, false, false, false, false, false⟩ := by
  intro h
  unfold willinglyAssumedRisk deemedBySubsection2 deemedBySubsection3 routeA routeB routeC at h
  cases h with
  | inl h1 => exact Bool.noConfusion h1
  | inr h =>
    cases h with
    | inl h2 =>
      cases h2 with
      | inl hi => exact Bool.noConfusion hi
      | inr hc => exact Bool.noConfusion hc
    | inr h3 =>
      cases h3 with
      | inl ha => exact Bool.noConfusion ha.1
      | inr h =>
        cases h with
        | inl hb => exact Bool.noConfusion hb.1
        | inr hc => exact Bool.noConfusion hc.1

/-- A deemed entrant (criminal intent) and an occupier who created a
    danger with deliberate intent to harm: the residual duty in
    subsection 4 (1) is breached. -/
example : residualDutyBreached ⟨false, true, false, false, false, false, false, false, false, false⟩ ⟨true, false⟩ :=
  ⟨Or.inr (Or.inl (Or.inl rfl)), Or.inl rfl⟩

/-- A deemed entrant and an occupier who did neither: the residual
    duty is not breached. -/
example : ¬ residualDutyBreached ⟨false, true, false, false, false, false, false, false, false, false⟩ ⟨false, false⟩ :=
  residual_not_breached_without_intent_or_recklessness _ _ rfl rfl

/-! ## Subsection 4 (3.1): what is not a fee

For greater certainty, the following do not constitute a fee for
entry or activity of the person for the purposes of subclause
(3) (c) (i): 1. a fee charged for a purpose incidental to the entry
or activity, such as for parking; 2. the receipt by a non-profit
recreation club or association of a benefit or payment from or under
the authority of a government or government agency. Subclause
(3) (c) (i) itself also excepts a benefit or payment received from
a government or government agency or a non-profit recreation club
or association. The French text agrees. -/

/-- Kinds of payment an entry might involve. -/
inductive PaymentKind where
  | entryOrActivityFee
  | incidentalFee
  | governmentBenefitOrPayment
  | nonProfitClubGovernmentReceipt
  deriving DecidableEq, Repr

/-- Subsection 4 (3.1) with subclause (3) (c) (i): which payments
    count as a fee for the entry or activity of the person. Only a
    fee for the entry or activity itself counts. -/
def countsAsFee (p : PaymentKind) : Bool :=
  match p with
  | PaymentKind.entryOrActivityFee => true
  | PaymentKind.incidentalFee => false
  | PaymentKind.governmentBenefitOrPayment => false
  | PaymentKind.nonProfitClubGovernmentReceipt => false

/-- A fee for the entry itself counts as a fee. -/
example : countsAsFee PaymentKind.entryOrActivityFee = true := rfl

/-- An incidental fee, such as for parking, is not a fee: paragraph 1
    of subsection 4 (3.1). -/
example : countsAsFee PaymentKind.incidentalFee = false := rfl

/-- A benefit or payment received from a government or government
    agency or a non-profit recreation club or association is not a
    fee: subclause 4 (3) (c) (i). -/
example : countsAsFee PaymentKind.governmentBenefitOrPayment = false := rfl

/-- A non-profit recreation club's receipt of a government benefit or
    payment is not a fee: paragraph 2 of subsection 4 (3.1). -/
example : countsAsFee PaymentKind.nonProfitClubGovernmentReceipt = false := rfl

/-! ## Subsection 4 (4): the listed premises

The premises referred to in subsection (3) are: (a) a rural premises
that is (i) used for agricultural purposes, including land under
cultivation, orchards, pastures, woodlots and farm ponds, (ii)
vacant or undeveloped premises, (iii) forested or wilderness
premises; (b) golf courses when not open for playing; (c) utility
rights-of-way and corridors, excluding structures located thereon;
(d) unopened road allowances; (e) private roads reasonably marked
by notice as such; (f) recreational trails reasonably marked by
notice as such; and (g) portage routes. The conditions inside the
names (a golf course only when not open for playing, a road or
trail only when reasonably marked by notice, a corridor excluding
its structures) are part of each entry. The French text agrees. -/

/-- The premises subsection 4 (4) lists: clause (a)'s three kinds of
    rural premises, then clauses (b) to (g). -/
inductive ListedPremises where
  | ruralAgricultural
  | ruralVacantOrUndeveloped
  | ruralForestedOrWilderness
  | golfCourseNotOpenForPlaying
  | utilityRightOfWayOrCorridorExcludingStructures
  | unopenedRoadAllowance
  | privateRoadReasonablyMarkedByNotice
  | recreationalTrailReasonablyMarkedByNotice
  | portageRoute
  deriving DecidableEq, Repr

/-- Subsection 4 (4): the whole list. -/
def listedPremises : List ListedPremises :=
  [ListedPremises.ruralAgricultural,
   ListedPremises.ruralVacantOrUndeveloped,
   ListedPremises.ruralForestedOrWilderness,
   ListedPremises.golfCourseNotOpenForPlaying,
   ListedPremises.utilityRightOfWayOrCorridorExcludingStructures,
   ListedPremises.unopenedRoadAllowance,
   ListedPremises.privateRoadReasonablyMarkedByNotice,
   ListedPremises.recreationalTrailReasonablyMarkedByNotice,
   ListedPremises.portageRoute]

/-- Three rural kinds and clauses (b) to (g): nine entries. -/
example : listedPremises.length = 9 := rfl

/-- A portage route is listed: clause (g). -/
example : ListedPremises.portageRoute ∈ listedPremises := by decide

/-- A golf course when not open for playing is listed: clause (b). -/
example : ListedPremises.golfCourseNotOpenForPlaying ∈ listedPremises := by decide

/-- An unopened road allowance is listed: clause (d). -/
example : ListedPremises.unopenedRoadAllowance ∈ listedPremises := by decide

/-! ## Section 5: restriction of duty or liability

Subsection 5 (1): the duty of an occupier under this Act, or the
occupier's liability for breach thereof, shall not be restricted or
excluded by any contract to which the person to whom the duty is
owed is not a party, whether or not the occupier is bound by the
contract to permit such person to enter or use the premises.

Subsection 5 (2): a contract shall not by virtue of this Act have
the effect, unless it expressly so provides, of making an occupier
who has taken reasonable care liable to any person not a party to
the contract for dangers due to the faulty execution of any work of
construction, maintenance or repair, or other like operation by
persons other than the occupier, employees of the occupier and
persons acting under the occupier's direction and control.

Subsection 5 (3): where an occupier is free to restrict, modify or
exclude the occupier's duty of care or the occupier's liability for
breach thereof, the occupier shall take reasonable steps to bring
such restriction, modification or exclusion to the attention of the
person to whom the duty is owed. The French text agrees; its
"sous son contrôle et son autorité" in subsection (2) is the
English "under the occupier's direction and control". -/

/-- The facts subsection 5 (1) turns on. The subsection applies
    whether or not the occupier is bound by the contract to permit
    the person to enter or use the premises; the model keeps that
    fact in view and the outcome ignores it. -/
structure RestrictionFacts where
  personOwedIsParty : Bool
  occupierBoundToPermitEntry : Bool

/-- Subsection 5 (1): restriction or exclusion by contract is barred
    exactly where the person to whom the duty is owed is not a party
    to the contract. -/
def restrictionBarredBy5_1 (f : RestrictionFacts) : Prop :=
  f.personOwedIsParty = false

/-- A non-party: the restriction is barred. -/
example : restrictionBarredBy5_1 ⟨false, false⟩ := rfl

/-- A non-party, and the occupier bound by the contract to permit
    entry: still barred. The subsection says "whether or not". -/
example : restrictionBarredBy5_1 ⟨false, true⟩ := rfl

/-- A party to the contract: subsection 5 (1) does not bar the restriction. -/
theorem not_barred_when_party (f : RestrictionFacts) :
    f.personOwedIsParty = true → ¬ restrictionBarredBy5_1 f := by
  intro hp h
  unfold restrictionBarredBy5_1 at h
  rw [hp] at h
  exact Bool.noConfusion h

/-- The facts subsection 5 (2) turns on: an occupier who has taken
    reasonable care, a claimant who is not a party to the contract,
    a danger due to the faulty execution of work by persons other
    than the occupier, the occupier's employees and persons acting
    under the occupier's direction and control, and whether the
    contract expressly provides for the liability. -/
structure FaultyWorkFacts where
  occupierTookReasonableCare : Bool
  claimantIsParty : Bool
  faultyWorkByOthers : Bool
  contractExpresslyProvides : Bool

/-- Subsection 5 (2): the contract makes the occupier liable to the
    non-party for the faulty-work danger, by virtue of this Act,
    exactly where all four facts hold, the express provision included. -/
def liableToNonPartyByContract (f : FaultyWorkFacts) : Prop :=
  f.occupierTookReasonableCare = true ∧ f.claimantIsParty = false ∧
  f.faultyWorkByOthers = true ∧ f.contractExpresslyProvides = true

/-- No express provision: the contract does not make the occupier
    liable. That is the rule subsection 5 (2) states first. -/
theorem no_express_provision_no_liability (f : FaultyWorkFacts) :
    f.contractExpresslyProvides = false → ¬ liableToNonPartyByContract f := by
  intro hf h
  unfold liableToNonPartyByContract at h
  rw [hf] at h
  exact Bool.noConfusion h.2.2.2

/-- A claimant who is a party to the contract is outside subsection
    5 (2), which speaks only of persons not a party. -/
theorem party_claimant_outside_5_2 (f : FaultyWorkFacts) :
    f.claimantIsParty = true → ¬ liableToNonPartyByContract f := by
  intro hf h
  unfold liableToNonPartyByContract at h
  rw [hf] at h
  exact Bool.noConfusion h.2.1

/-- All four facts, the express provision included: the contract
    makes the occupier liable to the non-party. -/
example : liableToNonPartyByContract ⟨true, false, true, true⟩ :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Everything but the express provision: no liability under the contract. -/
example : ¬ liableToNonPartyByContract ⟨true, false, true, false⟩ :=
  no_express_provision_no_liability _ rfl

/-- The facts subsection 5 (3) turns on. -/
structure InformFacts where
  freeToRestrict : Bool
  didRestrict : Bool
  tookReasonableStepsToInform : Bool

/-- Subsection 5 (3): an occupier who is free to restrict, modify or
    exclude the duty or liability, and does so without taking
    reasonable steps to bring it to the attention of the person to
    whom the duty is owed, breaches subsection 5 (3). -/
def breachesSubsection5_3 (f : InformFacts) : Prop :=
  f.freeToRestrict = true ∧ f.didRestrict = true ∧
  f.tookReasonableStepsToInform = false

/-- Free to restrict, did restrict, took reasonable steps: no breach. -/
theorem steps_taken_no_breach_5_3 (f : InformFacts) :
    f.tookReasonableStepsToInform = true → ¬ breachesSubsection5_3 f := by
  intro hf h
  unfold breachesSubsection5_3 at h
  rw [hf] at h
  exact Bool.noConfusion h.2.2

/-- An occupier who does not restrict the duty owes no subsection
    5 (3) steps in respect of a restriction. -/
theorem no_restriction_no_breach_5_3 (f : InformFacts) :
    f.didRestrict = false → ¬ breachesSubsection5_3 f := by
  intro hf h
  unfold breachesSubsection5_3 at h
  rw [hf] at h
  exact Bool.noConfusion h.2.1

/-- Free, restricted, no steps taken: breach of subsection 5 (3). -/
example : breachesSubsection5_3 ⟨true, true, false⟩ := ⟨rfl, rfl, rfl⟩

/-- Free, restricted, steps taken: no breach. -/
example : ¬ breachesSubsection5_3 ⟨true, true, true⟩ :=
  steps_taken_no_breach_5_3 _ rfl

/-! ## Section 6: liability where independent contractor

Subsection 6 (1): where damage to any person or his or her property
is caused by the negligence of an independent contractor employed
by the occupier, the occupier is not on that account liable if in
all the circumstances the occupier had acted reasonably in
entrusting the work to the independent contractor, if the occupier
had taken such steps, if any, as the occupier reasonably ought in
order to be satisfied that the contractor was competent and that
the work had been properly done, and if it was reasonable that the
work performed by the independent contractor should have been
undertaken.

Subsection 6 (2): where there is more than one occupier of
premises, any benefit accruing by reason of subsection (1) to the
occupier who employed the independent contractor shall accrue to
all occupiers of the premises.

Subsection 6 (3) is a preservation note, recorded after the rules:
nothing in the section affects any duty of the occupier that is
non-delegable at common law or any provision in any other Act that
provides that an occupier is liable for the negligence of an
independent contractor. The French text agrees. -/

/-- The three conditions subsection 6 (1) names, for damage caused
    by the negligence of an independent contractor employed by the
    occupier. -/
structure ContractorFacts where
  reasonableToEntrust : Bool
  tookStepsCompetenceAndWork : Bool
  reasonableWorkForContractor : Bool

/-- Subsection 6 (1): the occupier is protected from liability on
    account of the contractor's negligence exactly where all three
    conditions hold. -/
def contractorProtection (f : ContractorFacts) : Prop :=
  f.reasonableToEntrust = true ∧ f.tookStepsCompetenceAndWork = true ∧
  f.reasonableWorkForContractor = true

/-- All three conditions: protection. -/
example : contractorProtection ⟨true, true, true⟩ := ⟨rfl, rfl, rfl⟩

/-- Entrusting the work to the contractor was not reasonable: no protection. -/
theorem no_protection_when_entrust_unreasonable (f : ContractorFacts) :
    f.reasonableToEntrust = false → ¬ contractorProtection f := by
  intro hf h
  unfold contractorProtection at h
  rw [hf] at h
  exact Bool.noConfusion h.1

/-- The occupier did not take the steps reasonably needed to be
    satisfied the contractor was competent and the work properly
    done: no protection. -/
theorem no_protection_when_no_steps (f : ContractorFacts) :
    f.tookStepsCompetenceAndWork = false → ¬ contractorProtection f := by
  intro hf h
  unfold contractorProtection at h
  rw [hf] at h
  exact Bool.noConfusion h.2.1

/-- It was not reasonable that the work should have been undertaken
    by an independent contractor: no protection. -/
theorem no_protection_when_work_unreasonable (f : ContractorFacts) :
    f.reasonableWorkForContractor = false → ¬ contractorProtection f := by
  intro hf h
  unfold contractorProtection at h
  rw [hf] at h
  exact Bool.noConfusion h.2.2

/-- Two of three conditions are not enough. -/
example : ¬ contractorProtection ⟨true, true, false⟩ :=
  no_protection_when_work_unreasonable _ rfl

/-- Subsection 6 (2): the benefit of the subsection (1) protection,
    stated for all occupiers of the premises. Where the employing
    occupier is protected, all occupiers have the benefit. -/
def protectionBenefitsAllOccupiers (f : ContractorFacts) : Prop :=
  contractorProtection f

/-- Subsection 6 (2): protection for the employing occupier is
    protection shared by every occupier. -/
theorem benefit_extends_to_all_occupiers (f : ContractorFacts) :
    contractorProtection f → protectionBenefitsAllOccupiers f := fun h => h

/-- The employing occupier protected: the benefit accrues to all. -/
example : protectionBenefitsAllOccupiers ⟨true, true, true⟩ := ⟨rfl, rfl, rfl⟩

/-- The subsection 6 (3) preservation, as data. -/
def section6_3Note : String :=
  "nothing in section 6 affects any duty of the occupier that is non-delegable at common law or any provision in any other Act that provides that an occupier is liable for the negligence of an independent contractor"

example : section6_3Note =
  "nothing in section 6 affects any duty of the occupier that is non-delegable at common law or any provision in any other Act that provides that an occupier is liable for the negligence of an independent contractor" := rfl

/-! ## Section 6.1: notice period, injury from snow or ice

Subsection 6.1 (1): no action shall be brought for the recovery of
damages for personal injury caused by snow or ice against a person
or persons listed in subsection (2) unless, within 60 days after
the occurrence of the injury, written notice of the claim,
including the date, time and location of the occurrence, has been
personally served on or sent by registered mail to at least one
person listed in subsection (2).

Subsection 6.1 (2): the persons are 1. an occupier; 2. an
independent contractor employed by the occupier to remove snow or
ice on the premises during the relevant period in which the injury
occurred.

Subsection 6.1 (3): an occupier that receives notice under
subsection (1) shall personally serve a copy of the notice on, or
send the notice by registered mail to, (a) any occupiers of the
premises during the relevant period in which the injury occurred,
and (b) any independent contractor employed by the occupier to
remove snow or ice on the premises during the relevant period.

Subsection 6.1 (4): an independent contractor employed by an
occupier to remove snow or ice on the premises that receives a
notice under subsection (1) shall personally serve a copy of the
notice on, or send the notice by registered mail to, the occupier
that employed the independent contractor.

Subsection 6.1 (5): failure to give notice in accordance with
subsection (1) is not a bar to the action in the case of the death
of the injured person as a result of the injury.

Subsection 6.1 (6): failure to give notice in accordance with
subsection (1) or insufficiency of the notice is not a bar to the
action if a judge finds that there is reasonable excuse for the
want or the insufficiency of the notice and that the defendant is
not prejudiced in its defence.

Subsection 6.1 (7): for greater certainty, the limitation on
bringing actions after the 60-day period set out in subsection (1)
no longer applies if notice is provided in accordance with that
subsection to any person listed in subsection (2), even if the
action is to be brought against a person that did not originally
receive the notice. Section 6.1 was added by 2020, c. 33 and came
into force on January 29, 2021. The French text agrees; on
subsection (7)'s wording, see the note in the file header. -/

/-- Subsection 6.1 (1): the notice period, in days after the
    occurrence of the injury. -/
def noticePeriodDays : Nat := 60

example : noticePeriodDays = 60 := rfl

/-- The two kinds of person subsection 6.1 (2) lists. -/
inductive ListedPerson61 where
  | occupier
  | snowIceContractor
  deriving DecidableEq, Repr

/-- Subsection 6.1 (2): the listed persons. The contractor entry is
    an independent contractor employed by the occupier to remove
    snow or ice on the premises during the relevant period in which
    the injury occurred. -/
def listedPersons61 : List ListedPerson61 :=
  [ListedPerson61.occupier, ListedPerson61.snowIceContractor]

/-- Two listed kinds of person. -/
example : listedPersons61.length = 2 := rfl

/-- An occupier is a listed person. -/
example : ListedPerson61.occupier ∈ listedPersons61 := by decide

/-- A snow or ice contractor is a listed person. -/
example : ListedPerson61.snowIceContractor ∈ listedPersons61 := by decide

/--
  The facts this model checks for one snow or ice personal injury
  claim and one defendant.

  The notice fields state subsection 6.1 (1)'s requirements: written
  notice of the claim, including the date, time and location of the
  occurrence, personally served on or sent by registered mail to at
  least one person listed in subsection (2), within 60 days after
  the occurrence of the injury. `noticeToListedPerson` records
  service on at least one listed person, not necessarily the
  defendant: subsection 6.1 (7) is why the two are kept apart. The
  last three fields are the subsection 6.1 (5) and (6) exceptions.
-/
structure SnowIceClaimFacts where
  personalInjuryBySnowOrIce : Bool
  defendantListed : Bool
  writtenNotice : Bool
  noticeIncludesDateTimeLocation : Bool
  servedOrRegisteredMail : Bool
  noticeToListedPerson : Bool
  daysAfterInjury : Nat
  injuredDiedFromInjury : Bool
  reasonableExcuseFound : Bool
  defendantNotPrejudiced : Bool

/-- Subsection 6.1 (1): notice complies where it is written, states
    the date, time and location of the occurrence, is personally
    served or sent by registered mail to at least one listed person,
    and all of that happens within 60 days after the injury. -/
def noticeComplies (f : SnowIceClaimFacts) : Prop :=
  f.writtenNotice = true ∧ f.noticeIncludesDateTimeLocation = true ∧
  f.servedOrRegisteredMail = true ∧ f.noticeToListedPerson = true ∧
  f.daysAfterInjury ≤ noticePeriodDays

/-- Notice on the sixtieth day is within the period: it complies. -/
example : noticeComplies ⟨true, true, true, true, true, true, 60, false, false, false⟩ :=
  ⟨rfl, rfl, rfl, rfl, by decide⟩

/-- Notice after the sixtieth day does not comply. -/
theorem notice_late_does_not_comply (f : SnowIceClaimFacts) :
    noticePeriodDays < f.daysAfterInjury → ¬ noticeComplies f := by
  intro hlt h
  exact Nat.not_le_of_gt hlt h.2.2.2.2

/-- Day 61: too late. -/
example : ¬ noticeComplies ⟨true, true, true, true, true, true, 61, false, false, false⟩ :=
  notice_late_does_not_comply _ (by decide)

/-- An unwritten notice does not comply, however quickly it is given. -/
theorem unwritten_notice_does_not_comply (f : SnowIceClaimFacts) :
    f.writtenNotice = false → ¬ noticeComplies f := by
  intro hf h
  unfold noticeComplies at h
  rw [hf] at h
  exact Bool.noConfusion h.1

/-- Notice that omits the date, time and location of the occurrence
    does not comply. -/
theorem notice_without_particulars_does_not_comply (f : SnowIceClaimFacts) :
    f.noticeIncludesDateTimeLocation = false → ¬ noticeComplies f := by
  intro hf h
  unfold noticeComplies at h
  rw [hf] at h
  exact Bool.noConfusion h.2.1

/-- Subsection 6.1 (1) with (5), (6) and (7): the action is barred
    where the claim is for personal injury caused by snow or ice
    against a listed person, no complying notice was given, the
    injured person did not die from the injury, and no judge has
    found both a reasonable excuse and no prejudice to the defence.
    By subsection (7), notice to any one listed person is complying
    notice against every listed person, which is why compliance does
    not ask whether this defendant received the notice. -/
def noticeBarApplies (f : SnowIceClaimFacts) : Prop :=
  f.personalInjuryBySnowOrIce = true ∧ f.defendantListed = true ∧
  ¬ noticeComplies f ∧ f.injuredDiedFromInjury = false ∧
  ¬ (f.reasonableExcuseFound = true ∧ f.defendantNotPrejudiced = true)

/-- The bar, assembled from its five conditions. -/
theorem bar_of_no_compliant_notice (f : SnowIceClaimFacts) :
    f.personalInjuryBySnowOrIce = true → f.defendantListed = true →
    ¬ noticeComplies f → f.injuredDiedFromInjury = false →
    ¬ (f.reasonableExcuseFound = true ∧ f.defendantNotPrejudiced = true) →
    noticeBarApplies f := fun a b c d e => ⟨a, b, c, d, e⟩

/-- No notice at all, no excuse: the action is barred. -/
example : noticeBarApplies ⟨true, true, false, false, false, false, 61, false, false, false⟩ :=
  bar_of_no_compliant_notice _ rfl rfl (unwritten_notice_does_not_comply _ rfl) rfl
    (by intro h; exact Bool.noConfusion h.1)

/-- Complying notice removes the bar, for every listed defendant:
    subsections 6.1 (1) and (7). -/
theorem compliant_notice_removes_bar (f : SnowIceClaimFacts) :
    noticeComplies f → ¬ noticeBarApplies f := by
  intro hc h
  exact h.2.2.1 hc

/-- Notice served on one listed person within the period, the action
    brought against another listed person who never received it: not
    barred. Subsection 6.1 (7). -/
example : ¬ noticeBarApplies ⟨true, true, true, true, true, true, 30, false, false, false⟩ :=
  compliant_notice_removes_bar _ ⟨rfl, rfl, rfl, rfl, by decide⟩

/-- Subsection 6.1 (5): where the injured person dies as a result of
    the injury, failure to give notice is not a bar. -/
theorem death_removes_bar (f : SnowIceClaimFacts) :
    f.injuredDiedFromInjury = true → ¬ noticeBarApplies f := by
  intro hd h
  unfold noticeBarApplies at h
  rw [hd] at h
  exact Bool.noConfusion h.2.2.2.1

/-- Death from the injury, and no notice given: not barred. -/
example : ¬ noticeBarApplies ⟨true, true, false, false, false, false, 61, true, false, false⟩ :=
  death_removes_bar _ rfl

/-- Subsection 6.1 (6): a judge's finding of reasonable excuse, with
    no prejudice to the defence, removes the bar. Both halves of the
    finding are required; the two fields are the finding, carried as
    fact inputs. -/
theorem excuse_removes_bar (f : SnowIceClaimFacts) :
    f.reasonableExcuseFound = true → f.defendantNotPrejudiced = true →
    ¬ noticeBarApplies f := by
  intro he hp h
  exact h.2.2.2.2 ⟨he, hp⟩

/-- Reasonable excuse found and no prejudice, notice late: not barred. -/
example : ¬ noticeBarApplies ⟨true, true, true, true, true, true, 90, false, true, true⟩ :=
  excuse_removes_bar _ rfl rfl

/-- An excuse with prejudice to the defence is not the subsection
    6.1 (6) finding: the bar stands where the other conditions hold. -/
example : noticeBarApplies ⟨true, true, false, false, false, false, 61, false, true, false⟩ :=
  bar_of_no_compliant_notice _ rfl rfl (unwritten_notice_does_not_comply _ rfl) rfl
    (by intro h; exact Bool.noConfusion h.2)

/-- A defendant who is not a listed person is outside subsection
    6.1 (1): the bar does not reach the action against them. -/
theorem unlisted_defendant_not_barred (f : SnowIceClaimFacts) :
    f.defendantListed = false → ¬ noticeBarApplies f := by
  intro hf h
  unfold noticeBarApplies at h
  rw [hf] at h
  exact Bool.noConfusion h.2.1

/-! ## Subsections 6.1 (3) and (4): forwarding the notice

An occupier that receives notice under subsection (1) must serve a
copy on, or send it by registered mail to, the other occupiers of
the premises during the relevant period and the snow or ice
contractors of that period. An independent contractor that receives
the notice must serve a copy on, or send it by registered mail to,
the occupier that employed it. Receipt is what raises the duty in
both subsections. -/

/-- Who a copy of the notice must be forwarded to. -/
inductive ForwardTarget where
  | otherOccupiersOfRelevantPeriod
  | snowIceContractorsOfRelevantPeriod
  | employingOccupier
  deriving DecidableEq, Repr

/-- Subsections 6.1 (3) and (4): the forwarding duty arises exactly
    on receipt of a notice under subsection (1). -/
def mustForwardCopy (receivedNotice : Bool) : Prop :=
  receivedNotice = true

/-- Receipt raises the duty. -/
example : mustForwardCopy true := rfl

/-- No receipt, no forwarding duty under these subsections. -/
example : ¬ mustForwardCopy false := by
  intro h
  exact Bool.noConfusion h

/-- Subsection 6.1 (3): the occupier's forwarding targets. -/
def occupierForwardTargets : List ForwardTarget :=
  [ForwardTarget.otherOccupiersOfRelevantPeriod,
   ForwardTarget.snowIceContractorsOfRelevantPeriod]

/-- Subsection 6.1 (4): the contractor's forwarding target. -/
def contractorForwardTargets : List ForwardTarget :=
  [ForwardTarget.employingOccupier]

/-- The occupier forwards to two targets. -/
example : occupierForwardTargets.length = 2 := rfl

/-- The contractor forwards to one target: the employing occupier. -/
example : contractorForwardTargets.length = 1 := rfl

/-- The employing occupier is the contractor's target. -/
example : ForwardTarget.employingOccupier ∈ contractorForwardTargets := by decide

/-- The other occupiers of the relevant period are among the
    occupier's targets. -/
example : ForwardTarget.otherOccupiersOfRelevantPeriod ∈ occupierForwardTargets := by decide

/-! ## Section 7: application of ss. 5 (1, 2) and 6

In so far as subsections 5 (1) and (2) prevent the duty of care
owed by an occupier, or liability for breach thereof, from being
restricted or excluded, they apply to contracts entered into both
before and after the commencement of this Act, and in so far as
section 6 enlarges the duty of care owed by an occupier, or
liability for breach thereof, it applies only in respect of
contracts entered into after the 8th day of September, 1980.
Contract dates are in YYYYMMDD form, against `cutoffDate`. The
French text agrees. -/

/-- Section 7, first half: subsections 5 (1) and (2), in their
    anti-restriction effect, apply to contracts entered into both
    before and after the commencement of this Act. No date is outside. -/
def section5RulesApplyToContract (contractDate : Nat) : Bool := true

/-- A contract from before the cutoff: subsections 5 (1) and (2) apply. -/
example : section5RulesApplyToContract 19750101 = true := rfl

/-- A contract from after the cutoff: subsections 5 (1) and (2) apply. -/
example : section5RulesApplyToContract 20250101 = true := rfl

/-- Section 7, second half: section 6, in so far as it enlarges the
    duty or liability, applies only in respect of contracts entered
    into after the 8th day of September, 1980. -/
def section6EnlargementApplies (contractDate : Nat) : Prop :=
  cutoffDate < contractDate

/-- A contract entered into on the day after the cutoff: section 6 applies. -/
example : section6EnlargementApplies 19800909 := by decide

/-- A contract entered into on the cutoff day itself is not after
    it: section 6's enlargement does not apply. -/
example : ¬ section6EnlargementApplies 19800908 := by decide

/-- A contract from before the cutoff: section 6's enlargement does not apply. -/
example : ¬ section6EnlargementApplies 19750101 := by decide

/-- At or before the cutoff, no section 6 enlargement, stated generally. -/
theorem section6_enlargement_not_retroactive (d : Nat) :
    d ≤ cutoffDate → ¬ section6EnlargementApplies d := by
  intro hd h
  unfold section6EnlargementApplies at h
  exact Nat.not_lt_of_ge hd h

/-! ## Section 8: obligations of landlord as occupier

Subsection 8 (1): where premises are occupied or used by virtue of
a tenancy under which the landlord is responsible for the
maintenance or repair of the premises, it is the duty of the
landlord to show towards any person, or the property brought on the
premises by those persons, the same duty of care in respect of
dangers arising from any failure on the landlord's part in carrying
out the landlord's responsibility as is required by this Act to be
shown by an occupier of the premises.

Subsection 8 (2): for the purposes of this section, a landlord
shall not be deemed to have made default in carrying out any
obligation to a person unless the landlord's default is such as to
be actionable at the suit of the person entitled to possession of
the premises.

Subsection 8 (3) is definitional and recorded as data below:
obligations imposed by any enactment by virtue of a tenancy are
treated as imposed by the tenancy, and "tenancy" includes a
statutory tenancy, an implied tenancy and any contract conferring
the right of occupation, and "landlord" is construed accordingly.

Subsection 8 (4): this section applies to all tenancies whether
created before or after the commencement of this Act. The French
text agrees. -/

/-- The facts subsections 8 (1) and (2) turn on. -/
structure LandlordFacts where
  responsibleForMaintenanceOrRepair : Bool
  dangerFromFailureInResponsibility : Bool
  defaultActionableByPossessionHolder : Bool

/-- Subsections 8 (1) and (2): the landlord owes the occupier's duty
    of care in respect of the danger where the landlord is
    responsible under the tenancy for maintenance or repair, the
    danger arises from a failure in carrying out that responsibility,
    and the default is actionable at the suit of the person entitled
    to possession. -/
def landlordOwesOccupierDuty (f : LandlordFacts) : Prop :=
  f.responsibleForMaintenanceOrRepair = true ∧
  f.dangerFromFailureInResponsibility = true ∧
  f.defaultActionableByPossessionHolder = true

/-- All three facts: the landlord owes the occupier's duty. -/
example : landlordOwesOccupierDuty ⟨true, true, true⟩ := ⟨rfl, rfl, rfl⟩

/-- Subsection 8 (2): a default that is not actionable at the suit
    of the person entitled to possession is not a default for this
    section, so the duty as stated does not arise from it. -/
theorem no_duty_when_default_not_actionable (f : LandlordFacts) :
    f.defaultActionableByPossessionHolder = false →
    ¬ landlordOwesOccupierDuty f := by
  intro hf h
  unfold landlordOwesOccupierDuty at h
  rw [hf] at h
  exact Bool.noConfusion h.2.2

/-- A landlord with no maintenance or repair responsibility under
    the tenancy is outside subsection 8 (1). -/
theorem no_duty_when_not_responsible (f : LandlordFacts) :
    f.responsibleForMaintenanceOrRepair = false →
    ¬ landlordOwesOccupierDuty f := by
  intro hf h
  unfold landlordOwesOccupierDuty at h
  rw [hf] at h
  exact Bool.noConfusion h.1

/-- Responsible, but the danger did not arise from a failure in
    carrying out that responsibility: outside subsection 8 (1). -/
example : ¬ landlordOwesOccupierDuty ⟨true, false, true⟩ := by
  intro h
  exact Bool.noConfusion h.2.1

/-- The kinds of tenancy subsection 8 (3) names: a tenancy in the
    ordinary sense, and the three the subsection adds. "Landlord" is
    construed accordingly. -/
inductive TenancyKind where
  | ordinary
  | statutory
  | implied
  | contractConferringRightOfOccupation
  deriving DecidableEq, Repr

/-- Subsection 8 (3): the tenancy kinds the section covers. -/
def tenancyKindsForSection8 : List TenancyKind :=
  [TenancyKind.ordinary,
   TenancyKind.statutory,
   TenancyKind.implied,
   TenancyKind.contractConferringRightOfOccupation]

/-- One ordinary kind and the three subsection 8 (3) adds: four. -/
example : tenancyKindsForSection8.length = 4 := rfl

/-- A statutory tenancy counts for section 8. -/
example : TenancyKind.statutory ∈ tenancyKindsForSection8 := by decide

/-- A contract conferring the right of occupation counts. -/
example : TenancyKind.contractConferringRightOfOccupation ∈ tenancyKindsForSection8 := by decide

/-- Subsection 8 (4): the section applies to all tenancies whether
    created before or after the commencement of this Act. -/
def section8AppliesToTenancy (tenancyCreatedDate : Nat) : Bool := true

/-- A tenancy created before the cutoff: section 8 applies. -/
example : section8AppliesToTenancy 19700101 = true := rfl

/-- A tenancy created after the cutoff: section 8 applies. -/
example : section8AppliesToTenancy 20200101 = true := rfl

/-! ## Section 9: preservation of higher obligations

Subsection 9 (1): nothing in this Act relieves an occupier of
premises in any particular case from any higher liability or any
duty to show a higher standard of care that in that case is
incumbent on the occupier by virtue of any enactment or rule of law
imposing special liability or standards of care on particular
classes of persons including, but without restricting the
generality of the foregoing, the obligations of (a) innkeepers,
subject to the Innkeepers Act, (b) common carriers, (c) bailees.

Subsection 9 (2): nothing in this Act shall be construed to affect
the rights, duties and liabilities resulting from an employer and
employee relationship where it exists.

Subsection 9 (3): the Negligence Act applies with respect to causes
of action to which this Act applies.

The section preserves; it states no decidable rule of its own, and
section 2 is expressly subject to it. Its contents are recorded as
data. The French text agrees ("aubergistes", "transporteurs",
"dépositaires"). -/

/-- What section 9 preserves, as data. -/
inductive PreservedItem where
  | innkeepersSubjectToInnkeepersAct
  | commonCarriers
  | bailees
  | employerEmployeeRelationship
  | negligenceActApplies
  deriving DecidableEq, Repr

/-- Section 9: the preserved items, clauses (a) to (c) of subsection
    (1), then subsections (2) and (3). -/
def preservedBySection9 : List PreservedItem :=
  [PreservedItem.innkeepersSubjectToInnkeepersAct,
   PreservedItem.commonCarriers,
   PreservedItem.bailees,
   PreservedItem.employerEmployeeRelationship,
   PreservedItem.negligenceActApplies]

/-- Five preserved items. -/
example : preservedBySection9.length = 5 := rfl

/-- The obligations of bailees are preserved: clause 9 (1) (c). -/
example : PreservedItem.bailees ∈ preservedBySection9 := by decide

/-- The employer and employee relationship is untouched: subsection 9 (2). -/
example : PreservedItem.employerEmployeeRelationship ∈ preservedBySection9 := by decide

/-! ## Section 10: Act binds Crown

Subsection 10 (1): this Act binds the Crown, subject to the Crown
Liability and Proceedings Act, 2019. That Act's content is outside
this block; the subjection is recorded here as a note.

Subsection 10 (2): this Act does not apply to the Crown or to any
municipal corporation, where the Crown or the municipal
corporation is an occupier of a public highway or a public road.
The French text agrees. -/

/-- The facts subsection 10 (2) turns on. -/
structure CrownFacts where
  isCrownOrMunicipal : Bool
  occupierOfPublicHighwayOrRoad : Bool

/-- Subsection 10 (2): the exception, where the Crown or a municipal
    corporation is an occupier of a public highway or a public road. -/
def crownExceptionApplies (f : CrownFacts) : Prop :=
  f.isCrownOrMunicipal = true ∧ f.occupierOfPublicHighwayOrRoad = true

/-- Section 10: the Act applies to the Crown or municipal occupier
    except where subsection (2)'s exception holds. Subsection (1)'s
    subjection to the Crown Liability and Proceedings Act, 2019 is
    recorded in the note above, not in this predicate. -/
def actAppliesToCrownOccupier (f : CrownFacts) : Prop :=
  ¬ crownExceptionApplies f

/-- The Crown as occupier of a public highway: the Act does not apply. -/
theorem crown_highway_not_applies (f : CrownFacts) :
    f.isCrownOrMunicipal = true → f.occupierOfPublicHighwayOrRoad = true →
    ¬ actAppliesToCrownOccupier f := by
  intro h1 h2 h
  exact h ⟨h1, h2⟩

/-- A private occupier of a public highway is not within subsection
    10 (2), which names only the Crown and municipal corporations:
    the Act applies. -/
theorem private_highway_applies (f : CrownFacts) :
    f.isCrownOrMunicipal = false → actAppliesToCrownOccupier f := by
  intro hf h
  unfold crownExceptionApplies at h
  rw [hf] at h
  exact Bool.noConfusion h.1

/-- The Crown as occupier of other premises: the Act applies, and
    binds the Crown under subsection 10 (1). -/
theorem crown_other_premises_applies (f : CrownFacts) :
    f.occupierOfPublicHighwayOrRoad = false → actAppliesToCrownOccupier f := by
  intro hf h
  unfold crownExceptionApplies at h
  rw [hf] at h
  exact Bool.noConfusion h.2

/-- Crown, public highway: outside the Act. -/
example : ¬ actAppliesToCrownOccupier ⟨true, true⟩ :=
  crown_highway_not_applies _ rfl rfl

/-- A municipal corporation as occupier of a public road is the
    same exception: subsection (2) names both. -/
example : crownExceptionApplies ⟨true, true⟩ := ⟨rfl, rfl⟩

/-- Crown, other premises: the Act applies. -/
example : actAppliesToCrownOccupier ⟨true, false⟩ :=
  crown_other_premises_applies _ rfl

/-- Private occupier, public highway: the Act applies. -/
example : actAppliesToCrownOccupier ⟨false, true⟩ :=
  private_highway_applies _ rfl

/-! ## Section 11: application of Act

This Act does not affect rights and liabilities of persons in
respect of causes of action arising before the 8th day of
September, 1980. Dates are in YYYYMMDD form, against `cutoffDate`.
The French text agrees. -/

/-- Section 11: the Act affects rights and liabilities in respect
    of a cause of action exactly where the cause of action arose on
    or after the 8th day of September, 1980. A cause of action
    arising before that day is untouched. -/
def actAffectsCauseOfAction (arisingDate : Nat) : Prop :=
  cutoffDate ≤ arisingDate

/-- A cause of action arising on the cutoff day: the Act affects it.
    Section 11 excepts only causes of action arising before that day. -/
example : actAffectsCauseOfAction 19800908 := by decide

/-- A cause of action arising the day before: untouched by the Act. -/
example : ¬ actAffectsCauseOfAction 19800907 := by decide

/-- A cause of action arising in 1975: untouched. -/
example : ¬ actAffectsCauseOfAction 19750601 := by decide

/-- A cause of action arising in 2020: the Act affects it. -/
example : actAffectsCauseOfAction 20200315 := by decide

end OnLaw.OLA90Rules
