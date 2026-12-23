# O. Reg. 163/24 source correspondence and checked examples

The [Logic](logic.md) predicates are small tests of the section 2 transition branches in the Rules layer (`OnLaw/Reg240163Rules.lean`). The cases assume the pinned O. Reg. 163/24 consolidation, from October 2, 2026, last amendment 325/26. Append the Lean block below to the one in Logic and run Lean 4.23.0.

| Anchor | Positive and negative cases |
| --- | --- |
| § 2 (1) (a) | A permit issued on December 31, 2024 (day 0) meets clause (a). A permit issued on January 1, 2025 (day 1) does not, and a project with no permit issued does not. |
| § 2 (1) (b) | Drawings substantially completed on December 31, 2024 with an application made on March 31, 2025 (day 90) meet clause (b). An application on April 1, 2025 (day 91), drawings substantially completed on January 1, 2025 (day 1), or either half missing, fails clause (b). |
| § 2 (2) | A project in clause (a) or clause (b) whose construction was commenced within six months after the permit was issued keeps O. Reg. 332/12 as it read on December 31, 2024. The same facts without timely commencement do not, and timely commencement in neither class continues nothing. |

```lean
open Reg240163
example : clauseA (some 0) = true := by decide
example : clauseA (some 1) = false := by decide
example : clauseA none = false := by decide
example : clauseB (some 0) (some 90) = true := by decide
example : clauseB (some 0) (some 91) = false := by decide
example : clauseB (some 1) (some 90) = false := by decide
example : clauseB (some 0) none = false := by decide
example : clauseB none (some 90) = false := by decide
example : oldCodeContinues (some 0) none none true = true := by decide
example : oldCodeContinues (some 1) none none true = false := by decide
example : oldCodeContinues none (some 0) (some 90) true = true := by decide
example : oldCodeContinues none (some 0) (some 91) true = false := by decide
example : oldCodeContinues (some 1) (some 1) (some 91) true = false := by decide
example : oldCodeContinues (some 0) none none false = false := by decide
theorem timelyStartAloneNotEnough (p d a : Option Nat) :
    inTransitionClass p d a = false → oldCodeContinues p d a true = false := by
  intro h
  simp [oldCodeContinues, h]
```

The executable checks cover the listed predicates. The content of the adopted building code, the content of O. Reg. 332/12, anything under the Building Code Act, 1992 itself, and the spent sections 3 and 4 remain outside this model.
```
