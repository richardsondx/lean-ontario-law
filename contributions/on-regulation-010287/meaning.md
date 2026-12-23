# O. Reg. 287/01 source correspondence and checked examples

The [Logic](logic.md) predicates are small tests of specific branches in the Rules layer, [`OnLaw/Reg010287Rules.lean`](../../OnLaw/Reg010287Rules.lean). The cases assume the pinned consolidation of O. Reg. 287/01 recorded in the [Text](text.md) layer (from September 30, 2005, last amendment 533/05). Append the Lean block below to the one in Logic and run Lean 4.23.0.

| Anchor | Positive and negative cases |
| --- | --- |
| § 1 | Parking garage or lot, concession stand, or property management services intended to relate only to the building are prescribed as services for a building. The same service not so intended is not prescribed. |
| § 2 (1), para. 1 | Services at the premises but duties not performed primarily there in the 13 weeks before the changeover date: prescribed. Duties performed primarily there, or no services at the premises: paragraph 1 fails. |
| § 2 (1), para. 2 | Services at the premises, not actively at work immediately before the changeover date, and not primarily there in the most recent 13 weeks of active employment: prescribed. Actively at work immediately before: paragraph 2 fails. |
| § 2 (1), para. 3 | Twelve weeks at the premises in the 26-week window is paragraph 3. Thirteen weeks is not. |
| § 2 (1), para. 4 | Refusing an offer that is reasonable in the circumstances is paragraph 4. Refusing an offer that is not reasonable is not, however clear the refusal. |
| § 2 (1), whole | Any one paragraph makes the employee prescribed, and Part XV of the Act does not bind the new provider for that employee. An employee attached to the premises on every measure, who refused no offer, is prescribed under no paragraph and gets no exemption from this Regulation. |
| § 2 (2) | Information requested under subsection 77 (1) of the Act: the replaced provider's terms at the request date must be taken into account. No request: subsection 2 (2) does not make those terms a mandatory circumstance. The English text says "the replaced provider" and the French text says "le premier fournisseur"; both name the outgoing provider. |
| §§ 2 (3), 2 (4) and 3 (4), 3 (5) | No exclusions: the window is the full 26 weeks. Two discontinued weeks and one leave week leave a 23-week window. The exclusions never lengthen the window past 26 weeks. |
| §§ 3 (1), 3 (2) | The subsection 77 (1) list has eight items and the subsection 77 (2) list has nine: the same eight plus the employee's name, residential address and telephone number. The identity item is required under subsection 77 (2) and is not one of the subsection 77 (1) items. |
| § 3 (3) | Hours vary from week to week: the regular hours item does not apply and weekly non-overtime hours are required. Hours do not vary: the regular item applies and no substitute is required. |

```lean
open Reg010287
example : prescribedService true = true := by decide
example : prescribedService false = false := by decide
example : para1 true false = true := by decide
example : para1 true true = false := by decide
example : para1 false false = false := by decide
example : para2 true false false = true := by decide
example : para2 true true false = false := by decide
example : para3 12 = true := by decide
example : para3 13 = false := by decide
example : para4 true true = true := by decide
example : para4 true false = false := by decide
example : prescribedEmployee true false false false = true := by decide
example : prescribedEmployee false false false true = true := by decide
example : prescribedEmployee false false false false = false := by decide
theorem exemptionIsPrescription (p1 p2 p3 p4 : Bool) :
    partXVExempt p1 p2 p3 p4 = prescribedEmployee p1 p2 p3 p4 := rfl
example : replacedTermsMustBeConsidered true = true := by decide
example : replacedTermsMustBeConsidered false = false := by decide
example : adjustedWindowWeeks 0 0 = 26 := by decide
example : adjustedWindowWeeks 2 1 = 23 := by decide
theorem windowNeverExceeds26 (d l : Nat) :
    adjustedWindowWeeks d l ≤ 26 := by
  unfold adjustedWindowWeeks
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)
example : identityItemRequired true = true := by decide
example : identityItemRequired false = false := by decide
example : regularHoursItemApplies true = false := by decide
example : weeklyNonOvertimeRequired true = true := by decide
example : regularHoursItemApplies false = true := by decide
example : weeklyNonOvertimeRequired false = false := by decide
```

The executable checks cover the listed predicates. What makes an offer reasonable beyond the one circumstance subsection 2 (2) names, the content of the eight information items, anything under the Employment Standards Act, 2000 itself, and the spent sections 4 and 5 remain outside this model.
