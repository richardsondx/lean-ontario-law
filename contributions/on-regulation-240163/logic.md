# O. Reg. 163/24 transition decision checks

This limited decision model implements the section 2 transition branches from the Rules layer (`OnLaw/Reg240163Rules.lean`). Use the [Text](text.md) edition and determine which code applies before evaluating inputs. Section 1 adopts the National Building Code of Canada 2020, as amended by the Ontario Amendments document dated October 1, 2026, as the building code; the content of the adopted code is data recorded in the Rules file and stays outside this model. Unknown facts stay unresolved upstream. This model does not decide anything under the Building Code Act, 1992 itself.

Dates are day numbers on the Rules file's count: day 0 is December 31, 2024, and day 90 is March 31, 2025. The six months of subsection 2 (2) are a calendar period, not a fixed day count, so the model takes commencement within six months after the permit was issued as a boolean input, exactly as the text states it.

- § 1. Which code applies. Construction outside the section 2 transition is governed by the building code section 1 adopts. This model decides only the transition question: whether Ontario Regulation 332/12, as it read on December 31, 2024, is deemed to continue in force for the project.
- § 2 (1) (a). Check the permit issue day. A permit issued on or before December 31, 2024 (day 0) meets clause (a). A permit issued later, or no permit at all, does not.
- § 2 (1) (b). Check both halves. The working drawings, plans and specifications must be substantially completed on or before December 31, 2024 (day 0), and an application for a permit must be made on or before March 31, 2025 (day 90), under O. Reg. 332/12 as it read on December 31, 2024. Either half missing or late fails clause (b).
- § 2 (2). Check the commencement limit. Subsection (1) does not apply unless the construction is commenced within six months after the permit is issued. Class membership without timely commencement continues nothing.
- Combined outcome. The old code continues exactly when the project is in clause (a) or clause (b) and the subsection 2 (2) commencement condition is met. Timely commencement alone, in neither class, continues nothing.

```lean
namespace Reg240163

/-- Day 0 of the section 2 day count: December 31, 2024, the date
    each subsection 2 (1) condition is measured against. -/
def anchorDay : Nat := 0

/-- The subsection 2 (1) (b) application deadline, March 31, 2025,
    on the same count: day 90. -/
def applicationDeadlineDay : Nat := 90

/-- Subsection 2 (1) (a): a permit has been issued on or before
    December 31, 2024, that is, on or before day 0. No permit issued
    does not meet clause (a). -/
def clauseA (permitIssuedDay : Option Nat) : Bool :=
  match permitIssuedDay with
  | some d => d ≤ anchorDay
  | none => false

/-- Subsection 2 (1) (b): the working drawings, plans and
    specifications were substantially completed on or before
    December 31, 2024 (day 0), and an application for a permit was
    made on or before March 31, 2025 (day 90). Both halves are
    required. -/
def clauseB (drawingsCompletedDay applicationDay : Option Nat) : Bool :=
  match drawingsCompletedDay, applicationDay with
  | some dd, some da => dd ≤ anchorDay && da ≤ applicationDeadlineDay
  | _, _ => false

/-- Subsection 2 (1), before the subsection (2) limit: the project is
    in one of the two transition classes, clause (a) or clause (b). -/
def inTransitionClass (permitIssuedDay drawingsCompletedDay applicationDay : Option Nat) : Bool :=
  clauseA permitIssuedDay || clauseB drawingsCompletedDay applicationDay

/-- Section 2 as a whole: Ontario Regulation 332/12, as it read on
    December 31, 2024, is deemed to continue in force for the project
    exactly when the project is in a subsection 2 (1) class and the
    construction was commenced within six months after the permit
    was issued. -/
def oldCodeContinues (permitIssuedDay drawingsCompletedDay applicationDay : Option Nat)
    (commencedWithinSixMonths : Bool) : Bool :=
  inTransitionClass permitIssuedDay drawingsCompletedDay applicationDay &&
    commencedWithinSixMonths

end Reg240163
```
