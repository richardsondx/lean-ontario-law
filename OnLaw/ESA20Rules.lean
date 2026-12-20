/-
  Employment Standards Act, 2000, s. 20(2). Rules layer for block on-esa-20-2.

  Pinned source: docs/esa-20-2.json in this repository.
  English: https://www.ontario.ca/laws/statute/00e41, version 2026-12-10,
  span sha256 f109a855de24dcbf6d3b40454cae50b5a91aef801d072c59c9c11febb949bf22.
  French: https://www.ontario.ca/lois/loi/00e41, version 2026-12-10,
  span sha256 d98da79843dd1b045434eb8fb833daadd149534a70816c954bd75a6dc6f5f7fa.
  Combined block hash:
  205f331daf697e361a8bcd09dbf59e11d9d78e607534f48c39afea5ed48e3075.

  Section 20(1), for context: an employer shall give an employee an eating
  period of at least 30 minutes at intervals that will result in the employee
  working no more than five consecutive hours without an eating period.

  Section 20(2), the provision modelled here: subsection (1) does not apply
  if the employer and the employee agree, whether or not in writing, that
  the employee is to be given two eating periods that together total at
  least 30 minutes in each consecutive five-hour period.

  Scope of this model: split eating periods, one consecutive five-hour
  window, a covered employee and two actual breaks. The model checks the
  agreement and the total minutes. The model does not decide general
  compliance with the Act.
-/

namespace OnLaw.ESA20Rules

/-- The pinned combined block hash for on-esa-20-2, from docs/rules-blocks.json. -/
def blockHash : String :=
  "205f331daf697e361a8bcd09dbf59e11d9d78e607534f48c39afea5ed48e3075"

example : blockHash = "205f331daf697e361a8bcd09dbf59e11d9d78e607534f48c39afea5ed48e3075" := rfl

/-- One consecutive five-hour window, in minutes. -/
def fiveHourWindowMinutes : Nat := 300

/--
  The facts this model checks for one employee in one five-hour window.

  `firstMinutes` and `secondMinutes` are the two eating periods the
  employee is to be given in that window. `agreed` records that the
  employer and the employee agreed to the split. `inWriting` records
  whether the agreement was in writing; section 20(2) works either way.
-/
structure Facts where
  covered : Bool
  agreed : Bool
  inWriting : Bool
  firstMinutes : Nat
  secondMinutes : Nat
  windowMinutes : Nat

/-- The two eating periods together, in minutes. -/
def totalMinutes (f : Facts) : Nat := f.firstMinutes + f.secondMinutes

/-- The window this model covers: a covered employee, one consecutive five-hour window. -/
def inScope (f : Facts) : Prop :=
  f.covered = true ∧ f.windowMinutes = fiveHourWindowMinutes

/--
  The section 20(2) exception conditions: an agreement, two actual eating
  periods, and a combined total of at least 30 minutes.
-/
def exceptionHolds (f : Facts) : Prop :=
  f.agreed = true ∧ 0 < f.firstMinutes ∧ 0 < f.secondMinutes ∧ 30 ≤ totalMinutes f

/--
  Whether the section 20(1) single eating period duty still applies.
  Section 20(2) says it does not apply when the exception conditions hold.
-/
def subsectionOneApplies (f : Facts) : Prop :=
  inScope f ∧ ¬ exceptionHolds f

/-- When the exception conditions hold in scope, subsection (1) does not apply. -/
theorem exception_removes_subsection_one (f : Facts) :
    inScope f → exceptionHolds f → ¬ subsectionOneApplies f := by
  intro _ hex h
  exact h.2 hex

/-- With no agreement, the exception does not hold, however long the breaks are. -/
theorem no_agreement_no_exception (f : Facts) :
    f.agreed = false → ¬ exceptionHolds f := by
  intro hag hex
  unfold exceptionHolds at hex
  rw [hag] at hex
  exact Bool.noConfusion hex.1

/-- A break of zero minutes is not one of the two actual eating periods. -/
theorem zero_break_no_exception (f : Facts) :
    f.firstMinutes = 0 → ¬ exceptionHolds f := by
  intro h0 hex
  unfold exceptionHolds at hex
  rw [h0] at hex
  exact Nat.lt_irrefl 0 hex.2.1

/-- Two breaks under 30 minutes together do not meet the exception total. -/
theorem short_total_no_exception (f : Facts) :
    totalMinutes f < 30 → ¬ exceptionHolds f := by
  intro hlt hex
  exact Nat.not_le_of_gt hlt hex.2.2.2

/-- The exception does not depend on the agreement being in writing. -/
theorem exception_ignores_writing (f : Facts) (b : Bool) :
    exceptionHolds { f with inWriting := b } ↔ exceptionHolds f := by
  constructor
  · intro h
    exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2⟩
  · intro h
    exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2⟩

/-- Fifteen minutes plus fifteen minutes meets the 30 minute total. -/
example : exceptionHolds ⟨true, true, false, 15, 15, 300⟩ := by
  exact ⟨rfl, by decide, by decide, by decide⟩

/-- Twenty minutes plus ten minutes meets the total, in writing or not. -/
example : exceptionHolds ⟨true, true, true, 20, 10, 300⟩ := by
  exact ⟨rfl, by decide, by decide, by decide⟩

/-- Ten minutes plus ten minutes falls short of the 30 minute total. -/
example : ¬ exceptionHolds ⟨true, true, false, 10, 10, 300⟩ := by
  intro h
  exact absurd h.2.2.2 (by decide)

/-- The same split, with no agreement, leaves subsection (1) in place. -/
example : subsectionOneApplies ⟨true, false, false, 15, 15, 300⟩ := by
  refine ⟨⟨rfl, rfl⟩, ?_⟩
  intro h
  exact Bool.noConfusion h.1

/-- The agreed split, in scope, takes subsection (1) away. -/
example : ¬ subsectionOneApplies ⟨true, true, false, 15, 15, 300⟩ :=
  exception_removes_subsection_one _ ⟨rfl, rfl⟩ ⟨rfl, by decide, by decide, by decide⟩

end OnLaw.ESA20Rules
