# O. Reg. 522/05 source correspondence and checked examples

The [Logic](logic.md) predicates are small tests of specific branches in the Rules layer, `OnLaw/Reg050522Rules.lean`. The cases assume the June 11, 2012 consolidation of O. Reg. 522/05 pinned in the [Text](text.md) record. Append the Lean block below to the one in Logic and run Lean 4.23.0.

| Anchor | Positive and negative cases |
| --- | --- |
| Section 1 | An arbitrator appointed under section 150.4 of the Act, with no agreed method of arbitration: the Regulation applies. An agreed method takes the case out, and so does the absence of an appointment. |
| Subsection 2 (1) | A first day seven days after the appointment is within the convening limit. A first day eight days after the appointment is past it. |
| Subsection 2 (2) | With monetary items in dispute, two filings are due on or before the first day. With none, only the joint written statement is due. |
| Subsection 3 (1) and section 4 | An item the arbitrator classifies as monetary goes to mediation-final offer selection. Any other item goes to mediation-arbitration. The classification changes the method. |
| Section 5 | A monetary award on day seven is in time and on day eight is late. A remaining-items award on day eight and on day 30 is in time, and on day 31 is late. |
| Subsection 3 (6) | A new agreement executed before completion and now in force terminates the proceedings. Executed but not yet in force does not. No settlement means no termination under this subsection, even if some other agreement is in force. |
| Subsection 6 (4) | Documents given by the arbitrator, with one party failing to execute within seven days, come into force as though executed. Both parties executing in time keeps the deeming rule off. Documents never given leave the branch unreached. |

```lean
open Reg050522
example : applies true false = true := by decide
example : applies true true = false := by decide
example : applies false false = false := by decide
example : conveneInTime 7 = true := by decide
example : conveneInTime 8 = false := by decide
example : filingsDue true = 2 := by decide
example : filingsDue false = 1 := by decide
example : methodFor true = .finalOfferSelection := by decide
example : methodFor false = .mediationArbitration := by decide
theorem classificationChangesMethod : methodFor true ≠ methodFor false := by decide
example : awardInTime true 7 = true := by decide
example : awardInTime true 8 = false := by decide
example : awardInTime false 8 = true := by decide
example : awardInTime false 30 = true := by decide
example : awardInTime false 31 = false := by decide
example : terminated true true = true := by decide
example : terminated true false = false := by decide
example : terminated false true = false := by decide
example : deemedInForce true true false = some true := by decide
example : deemedInForce true false true = some true := by decide
example : deemedInForce true true true = some false := by decide
example : deemedInForce false false false = none := by decide
```

The executable checks cover the listed predicates. The arbitrator's classification calls, the powers granted by subsection 48 (12) of the Act, the "as soon as possible" duty in subsection 2 (1), and whether documents were in fact prepared, executed or given remain outside this model.
