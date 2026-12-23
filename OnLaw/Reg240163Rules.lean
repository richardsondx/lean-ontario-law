/-
  Ontario Regulation 163/24, BUILDING CODE, under the Building Code
  Act, 1992. Rules layer for block on-regulation-240163.

  Pinned scope: docs/scope-review.json in this repository, revision
  560dff10283443a7f5847fc14bda3a6a9c0ccd5e, instrument
  regulation/240163, sections 1, 2, 3 and 4 in English and in French,
  status needs-reading. Structural evidence: Gen/en-regulations-15.lean
  and Gen/fr-regulations-13.lean.

  Source text fetched from e-Laws on Dec 23, 2026:
  English: https://www.ontario.ca/laws/api/v2/legislation/en/doc-search/regulation/240163
  JSON sha256 2ad4a1424f134a7499a384d41367c2eeaf6eb1c29da936f37bf3837d55f14dae.
  French: https://www.ontario.ca/laws/api/v2/legislation/fr/doc-search/reglement/240163
  JSON sha256 666c486b685ebf7bfe7a2360cfcf361d7c97d5ea7c6645f9d6d03c638a0e9e59.
  Consolidation period: from October 2, 2026. Last amendment: 325/26.
  Parent Act: Building Code Act, 1992, S.O. 1992, c. 23.

  What is modelled: section 1 (the adoption of the National Building
  Code of Canada 2020, as amended by the Ontario Amendments document
  dated October 1, 2026, as the building code), and section 2 (the
  transition that keeps Ontario Regulation 332/12, as it read on
  December 31, 2024, in force for two classes of construction, subject
  to the six-month commencement limit in subsection 2 (2)).

  What is not modelled: the content of the adopted code. Section 1
  adopts the National Building Code of Canada 2020 and the Ontario
  Amendments document by reference; the adopted documents are recorded
  below as data, in the section's own terms, and no rule is taken from
  inside them. Sections 3 and 4 carry no operative rule in either
  language: both are omitted in the consolidation (section 3 revoked
  other regulations, section 4 provided for the coming into force of
  provisions of this Regulation; both are spent). The revocation and
  the original coming into force provisions would have to be read in
  the as-made version of the Regulation. The model also does not
  decide anything under the Building Code Act, 1992 itself.

  English and French agree throughout: the same four sections, the
  same adoption, the same amendment document date (October 1, 2026 /
  le 1er octobre 2026), and the same transition dates in section 2
  (December 31, 2024; March 31, 2025; six months). No divergence was
  found.

  Dates in section 2 are modelled as day numbers on a single count
  whose day 0 is December 31, 2024, the date every subsection 2 (1)
  condition turns on. On that count, March 31, 2025, the subsection
  2 (1) (b) application deadline, is day 90 (31 days of January, 28
  days of February 2025, 31 days of March). Dates before the anchor
  are not represented on this count; every subsection 2 (1) date
  condition is an "on or before" test against the anchor or the
  deadline, so a qualifying date is day 0 or, for the application,
  any day up to day 90 counted from a project timeline that starts at
  or before the anchor. The six months of subsection 2 (2) are not a
  fixed number of days, so the model takes "commenced within six
  months after the permit was issued" as a boolean input, exactly as
  the text states it, rather than converting it to days.
-/

namespace OnLaw.Reg240163Rules

/-- The pinned scope revision for on-regulation-240163, from docs/scope-review.json. -/
def scopeRevision : String :=
  "560dff10283443a7f5847fc14bda3a6a9c0ccd5e"

example : scopeRevision = "560dff10283443a7f5847fc14bda3a6a9c0ccd5e" := rfl

/-- SHA-256 of the English e-Laws JSON document fetched Dec 23, 2026. -/
def sourceHashEn : String :=
  "2ad4a1424f134a7499a384d41367c2eeaf6eb1c29da936f37bf3837d55f14dae"

/-- SHA-256 of the French e-Laws JSON document fetched Dec 23, 2026. -/
def sourceHashFr : String :=
  "666c486b685ebf7bfe7a2360cfcf361d7c97d5ea7c6645f9d6d03c638a0e9e59"

example : sourceHashEn = "2ad4a1424f134a7499a384d41367c2eeaf6eb1c29da936f37bf3837d55f14dae" := rfl
example : sourceHashFr = "666c486b685ebf7bfe7a2360cfcf361d7c97d5ea7c6645f9d6d03c638a0e9e59" := rfl

/-! ## Section 1: the building code, adopted by reference

Section 1: "The code issued by the Canadian Commission on Building
and Fire Codes, part of National Research Council Canada, known as
CCBFC NRCC-CONST-56435E, "National Building Code of Canada 2020",
(First Printing), as amended by the document entitled "Ontario
Amendments to the National Building Code of Canada 2020", dated
October 1, 2026 and issued by the Ministry of Municipal Affairs and
Housing, are together adopted as the building code." The French text
adopts the same code and the same amendment document, dated
le 1er octobre 2026.

The section adopts two documents by reference and states no rule of
its own beyond the adoption, so both documents are recorded here as
data, in the section's own terms. No provision from inside either
document is encoded anywhere in this file. -/

/-- The code section 1 adopts: the National Building Code of Canada
    2020, in the section's own identifying terms. -/
def adoptedCode : String :=
  "CCBFC NRCC-CONST-56435E, National Building Code of Canada 2020 (First Printing), issued by the Canadian Commission on Building and Fire Codes, part of National Research Council Canada"

/-- The amendment document section 1 names: the Ontario Amendments to
    the National Building Code of Canada 2020, dated October 1, 2026.
    The date is the version marker for the Ontario layer: amending
    regulations that change only this date (most recently 325/26)
    restated section 1. -/
def amendmentDocument : String :=
  "Ontario Amendments to the National Building Code of Canada 2020, dated October 1, 2026, issued by the Ministry of Municipal Affairs and Housing"

example : adoptedCode =
  "CCBFC NRCC-CONST-56435E, National Building Code of Canada 2020 (First Printing), issued by the Canadian Commission on Building and Fire Codes, part of National Research Council Canada" := rfl

example : amendmentDocument =
  "Ontario Amendments to the National Building Code of Canada 2020, dated October 1, 2026, issued by the Ministry of Municipal Affairs and Housing" := rfl

/-- Section 1: the building code is the two adopted documents
    together, the code as amended by the amendment document. The list
    is the whole of what section 1 adopts; the Regulation adopts
    nothing else as the building code. -/
def buildingCodeComponents : List String :=
  [adoptedCode, amendmentDocument]

/-- Section 1 adopts exactly two components. -/
example : buildingCodeComponents.length = 2 := rfl

/-- The National Building Code of Canada 2020 is one of the adopted
    components. -/
example : adoptedCode ∈ buildingCodeComponents := by decide

/-- The Ontario Amendments document is one of the adopted components. -/
example : amendmentDocument ∈ buildingCodeComponents := by decide

/-! ## Subsection 2 (1): the transition classes

Subsection 2 (1): "Subject to subsection (2), Ontario Regulation
332/12 (Building Code) made under the Act, as it read on
December 31, 2024, is deemed to continue in force with respect to
construction,
  (a) for which a permit has been issued on or before
      December 31, 2024; or
  (b) for which the working drawings, plans and specifications are
      substantially completed on or before December 31, 2024, and for
      which an application for a permit is made on or before
      March 31, 2025 under that regulation, as it read on
      December 31, 2024."

The French text agrees, date for date. The dates are modelled as day
numbers with day 0 = December 31, 2024, so "on or before
December 31, 2024" is day ≤ 0 and "on or before March 31, 2025" is
day ≤ 90. -/

/-- Day 0 of the section 2 day count: December 31, 2024, the date
    each subsection 2 (1) condition is measured against. -/
def transitionAnchorDay : Nat := 0

/-- The subsection 2 (1) (b) application deadline, March 31, 2025, on
    the section 2 day count: 31 days of January, 28 days of February
    2025 (2025 is not a leap year) and 31 days of March after
    December 31, 2024. -/
def applicationDeadlineDay : Nat := 90

/-- The deadline is the 90 days the calendar gives. -/
theorem application_deadline_is_day_90 : applicationDeadlineDay = 90 := rfl

/--
  The facts this model checks for one construction project under
  section 2.

  `permitIssuedDay` is the day the permit was issued, on the count
  whose day 0 is December 31, 2024, or `none` if no permit has been
  issued. `drawingsCompletedDay` is the day the working drawings,
  plans and specifications were substantially completed, or `none` if
  they are not substantially completed. `applicationDay` is the day
  the permit application was made, or `none` if none was made.
  `commencedWithinSixMonthsOfPermit` records subsection 2 (2)'s
  condition: whether the construction was commenced within six months
  after the permit was issued.
-/
structure TransitionFacts where
  permitIssuedDay : Option Nat
  drawingsCompletedDay : Option Nat
  applicationDay : Option Nat
  commencedWithinSixMonthsOfPermit : Bool

/-- Subsection 2 (1) (a): a permit has been issued on or before
    December 31, 2024, that is, on or before day 0. A project with no
    permit issued does not meet clause (a). -/
def clauseA (f : TransitionFacts) : Prop :=
  ∃ d, f.permitIssuedDay = some d ∧ d ≤ transitionAnchorDay

/-- Subsection 2 (1) (b): the working drawings, plans and
    specifications were substantially completed on or before
    December 31, 2024 (day 0), and an application for a permit was
    made on or before March 31, 2025 (day 90), under Ontario
    Regulation 332/12 as it read on December 31, 2024. Both halves are
    required. -/
def clauseB (f : TransitionFacts) : Prop :=
  (∃ d, f.drawingsCompletedDay = some d ∧ d ≤ transitionAnchorDay) ∧
  (∃ d, f.applicationDay = some d ∧ d ≤ applicationDeadlineDay)

/-- Subsection 2 (1), before the subsection (2) limit: the project is
    in one of the two transition classes, clause (a) or clause (b). -/
def inTransitionClass (f : TransitionFacts) : Prop :=
  clauseA f ∨ clauseB f

/-- Clause (a), from its two facts: a permit issued on a day on or
    before the anchor day. -/
theorem clauseA_of_permit (f : TransitionFacts) (d : Nat) :
    f.permitIssuedDay = some d → d ≤ transitionAnchorDay → clauseA f :=
  fun h hd => ⟨d, h, hd⟩

/-- Clause (b), from its four facts: drawings substantially completed
    on a day on or before the anchor day, and an application made on
    a day on or before the application deadline. -/
theorem clauseB_of_parts (f : TransitionFacts) (dd da : Nat) :
    f.drawingsCompletedDay = some dd → dd ≤ transitionAnchorDay →
    f.applicationDay = some da → da ≤ applicationDeadlineDay → clauseB f :=
  fun h1 h2 h3 h4 => ⟨⟨dd, h1, h2⟩, ⟨da, h3, h4⟩⟩

/-- A permit issued after the anchor day defeats clause (a): if the
    permit was issued on a day past December 31, 2024, the project is
    not in clause (a), whatever else is true of it. -/
theorem not_clauseA_of_permit_after (f : TransitionFacts) (d : Nat) :
    f.permitIssuedDay = some d → transitionAnchorDay < d → ¬ clauseA f := by
  intro h hd hA
  obtain ⟨e, he, hle⟩ := hA
  rw [h] at he
  have hde : d = e := Option.some.inj he
  subst hde
  exact Nat.not_le_of_gt hd hle

/-- An application made after the deadline defeats clause (b): if the
    permit application was made on a day past March 31, 2025, the
    project is not in clause (b), whatever else is true of it. -/
theorem not_clauseB_of_application_after (f : TransitionFacts) (d : Nat) :
    f.applicationDay = some d → applicationDeadlineDay < d → ¬ clauseB f := by
  intro h hd hB
  obtain ⟨-, e, he, hle⟩ := hB
  rw [h] at he
  have hde : d = e := Option.some.inj he
  subst hde
  exact Nat.not_le_of_gt hd hle

/-- Drawings substantially completed after the anchor day defeat
    clause (b): if the working drawings, plans and specifications
    were substantially completed on a day past December 31, 2024, the
    project is not in clause (b), whatever else is true of it. -/
theorem not_clauseB_of_drawings_after (f : TransitionFacts) (d : Nat) :
    f.drawingsCompletedDay = some d → transitionAnchorDay < d → ¬ clauseB f := by
  intro h hd hB
  obtain ⟨⟨e, he, hle⟩, -⟩ := hB
  rw [h] at he
  have hde : d = e := Option.some.inj he
  subst hde
  exact Nat.not_le_of_gt hd hle

/-- A permit issued on December 31, 2024 itself, day 0, meets
    clause (a): the text says "on or before". -/
theorem clauseA_permit_on_anchor_day :
    clauseA ⟨some 0, none, none, false⟩ :=
  clauseA_of_permit _ 0 rfl (Nat.le_refl 0)

/-- Boundary: a permit issued on January 1, 2025, day 1, the first day
    after the anchor, does not meet clause (a). -/
theorem clauseA_permit_after_anchor_fails :
    ¬ clauseA ⟨some 1, none, none, false⟩ :=
  not_clauseA_of_permit_after _ 1 rfl (by decide)

/-- Clause (a) needs an issued permit: a project with no permit
    issued is not in clause (a), however early its drawings and
    application are. -/
theorem clauseA_needs_permit (f : TransitionFacts) :
    f.permitIssuedDay = none → ¬ clauseA f := by
  intro h hA
  obtain ⟨d, hd, -⟩ := hA
  rw [h] at hd
  exact Option.noConfusion hd

/-- The full clause (b) case: drawings substantially completed on
    December 31, 2024 and a permit application made on March 31,
    2025, both on their last qualifying days. -/
theorem clauseB_both_on_last_days :
    clauseB ⟨none, some 0, some 90, false⟩ :=
  clauseB_of_parts _ 0 90 rfl (Nat.le_refl 0) rfl (Nat.le_refl 90)

/-- Boundary: an application made on April 1, 2025, day 91, is one day
    too late for clause (b), even with drawings completed in time. -/
theorem clauseB_application_day_91_too_late :
    ¬ clauseB ⟨none, some 0, some 91, false⟩ :=
  not_clauseB_of_application_after _ 91 rfl (by decide)

/-- Boundary: drawings substantially completed on January 1, 2025,
    day 1, miss clause (b), even with an application made in time. -/
theorem clauseB_drawings_day_1_too_late :
    ¬ clauseB ⟨none, some 1, some 90, false⟩ :=
  not_clauseB_of_drawings_after _ 1 rfl (by decide)

/-- Clause (b) needs both halves: drawings in time with no
    application made is not clause (b). -/
theorem clauseB_needs_application (f : TransitionFacts) :
    f.applicationDay = none → ¬ clauseB f := by
  intro h hB
  obtain ⟨-, d, hd, -⟩ := hB
  rw [h] at hd
  exact Option.noConfusion hd

/-- Clause (b) needs both halves: an application in time with
    drawings never substantially completed is not clause (b). -/
theorem clauseB_needs_drawings (f : TransitionFacts) :
    f.drawingsCompletedDay = none → ¬ clauseB f := by
  intro h hB
  obtain ⟨⟨d, hd, -⟩, -⟩ := hB
  rw [h] at hd
  exact Option.noConfusion hd

/-! ## Subsections 2 (1) and 2 (2): when the old code continues

Subsection 2 (2): "Subsection (1) does not apply unless the
construction is commenced within six months after the permit is
issued." The French text agrees: "Le paragraphe (1) ne s'applique
que si la construction commence dans les six mois qui suivent la
délivrance du permis."

So Ontario Regulation 332/12, as it read on December 31, 2024, is
deemed to continue in force for a project exactly when the project is
in a subsection 2 (1) class and the construction was commenced within
six months after the permit was issued. Six months is a calendar
period, not a fixed day count, so the model takes it as the boolean
input the text states. -/

/-- The old regulation whose continuation section 2 governs: Ontario
    Regulation 332/12 (Building Code), as it read on December 31,
    2024. Recorded as data; its content is outside this block. -/
def continuedRegulation : String :=
  "Ontario Regulation 332/12 (Building Code), as it read on December 31, 2024"

example : continuedRegulation =
  "Ontario Regulation 332/12 (Building Code), as it read on December 31, 2024" := rfl

/-- Section 2 as a whole: Ontario Regulation 332/12, as it read on
    December 31, 2024, is deemed to continue in force for the project
    exactly when the project is in a subsection 2 (1) class and
    subsection 2 (2)'s commencement condition is met. -/
def oldCodeContinues (f : TransitionFacts) : Prop :=
  inTransitionClass f ∧ f.commencedWithinSixMonthsOfPermit = true

/-- A clause (a) project that commenced in time keeps the old code. -/
theorem continues_clauseA_commenced_in_time :
    oldCodeContinues ⟨some 0, none, none, true⟩ :=
  ⟨Or.inl (clauseA_of_permit _ 0 rfl (Nat.le_refl 0)), rfl⟩

/-- A clause (b) project that commenced in time keeps the old code. -/
theorem continues_clauseB_commenced_in_time :
    oldCodeContinues ⟨none, some 0, some 90, true⟩ :=
  ⟨Or.inr (clauseB_of_parts _ 0 90 rfl (Nat.le_refl 0) rfl (Nat.le_refl 90)), rfl⟩

/-- Subsection 2 (2) is a real limit: a project whose construction was
    not commenced within six months after the permit was issued does
    not keep the old code under section 2, whichever class it is in. -/
theorem no_continuation_without_timely_commencement (f : TransitionFacts) :
    f.commencedWithinSixMonthsOfPermit = false → ¬ oldCodeContinues f := by
  intro h hcont
  rw [h] at hcont
  exact Bool.noConfusion hcont.2

/-- A project in neither subsection 2 (1) class is outside the
    transition altogether: the two clauses are the whole of
    subsection 2 (1). -/
theorem not_inTransitionClass (f : TransitionFacts) :
    ¬ clauseA f → ¬ clauseB f → ¬ inTransitionClass f := by
  intro hA hB h
  unfold inTransitionClass at h
  cases h with
  | inl h1 => exact hA h1
  | inr h2 => exact hB h2

/-- Timely commencement alone is not enough: a project in neither
    subsection 2 (1) class does not keep the old code, however soon it
    commenced. Here the permit was issued after the anchor day, the
    drawings were completed after the anchor day, and the application
    was made after the deadline. -/
theorem no_continuation_outside_classes :
    ¬ oldCodeContinues ⟨some 1, some 1, some 91, true⟩ := by
  intro h
  exact not_inTransitionClass _
    (not_clauseA_of_permit_after _ 1 rfl (by decide))
    (not_clauseB_of_drawings_after _ 1 rfl (by decide)) h.1

/-- The section 2 outcome, stated both ways for clause (a): a permit
    issued on or before December 31, 2024 keeps the old code exactly
    when the construction was commenced within six months after the
    permit was issued. -/
theorem clauseA_outcome_iff (d : Nat) (c : Bool) (hd : d ≤ transitionAnchorDay) :
    oldCodeContinues ⟨some d, none, none, c⟩ ↔ c = true := by
  constructor
  · intro h
    exact h.2
  · intro h
    exact ⟨Or.inl (clauseA_of_permit _ d rfl hd), h⟩

/-- The section 2 outcome, stated both ways for clause (b): drawings
    substantially completed on or before December 31, 2024 and an
    application made on or before March 31, 2025 keep the old code
    exactly when the construction was commenced within six months
    after the permit was issued. -/
theorem clauseB_outcome_iff (dd da : Nat) (c : Bool)
    (hdd : dd ≤ transitionAnchorDay) (hda : da ≤ applicationDeadlineDay) :
    oldCodeContinues ⟨none, some dd, some da, c⟩ ↔ c = true := by
  constructor
  · intro h
    exact h.2
  · intro h
    exact ⟨Or.inr (clauseB_of_parts _ dd da rfl hdd rfl hda), h⟩

/-! ## Sections 3 and 4

No rules are encoded for sections 3 and 4. In the consolidation both
are omitted in each language: section 3 revoked other regulations
("Omitted (revokes other Regulations)" / "Omis (abrogation d'autres
règlements)") and section 4 provided for the coming into force of
provisions of this Regulation ("Omitted (provides for coming into
force of provisions of this Regulation)" / "Omis (entrée en vigueur
de dispositions du présent règlement)"). Neither carries operative
text in the consolidated version; the revocation and the original
coming into force provisions would have to be read in the as-made
version of the Regulation, outside this scope. -/

end OnLaw.Reg240163Rules
