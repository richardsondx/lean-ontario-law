# O. Reg. 278/02 source correspondence and checked examples

The [Logic](logic.md) predicates are small tests of specific branches in the [Rules file](../../OnLaw/Reg020278Rules.lean). The cases assume the pinned O. Reg. 278/02 consolidation, from March 30, 2016. Append the Lean block below to the one in Logic and run Lean 4.23.0.

| Anchor | Positive and negative cases |
| --- | --- |
| § 1 | A clause 408 (4) (d) by-law deferring principal only triggers the Regulation, and so does one deferring interest only. A by-law deferring neither is outside section 1, and so is a deferral by-law outside clause 408 (4) (d). |
| § 2(1) | A statement adopted before the by-law meets the step. A statement adopted only after the by-law fails, and passing the by-law with no statement fails. No such by-law passed, nothing is imposed. |
| § 2(2) | Considering all five matters completes the step. Leaving out clause (e), the financial and other risks, leaves it incomplete with the other four present. |
| § 3(1) | One report meets the duty when debentures are outstanding and council provided for no more. Council provided for four and two presented fails, even past the once-a-year floor. No debentures outstanding, no report is due. |
| § 3(2) | The five fixed items in clauses (a) to (e) make the contents complete, and extra clause (f) information does not disturb that. Leaving out clause (b), the compliance statement, leaves the contents incomplete. Clause (f) requires further information only when council requires it or the treasurer thinks it should be included. |

```lean
open Reg020278
example : triggers true true false = true := by decide
example : triggers true false true = true := by decide
example : triggers true true true = true := by decide
example : triggers true false false = false := by decide
example : triggers false true true = false := by decide
theorem principal_alone_triggers (u i : Bool) :
    triggers u true i = u := by
  cases u <;> simp [triggers]
theorem no_deferral_never_triggers (u : Bool) :
    triggers u false false = false := by simp [triggers]
example : statementOk true true true = true := by decide
example : statementOk true true false = false := by decide
example : statementOk true false false = false := by decide
example : statementOk false false false = true := by decide
example : allConsidered requiredConsiderations = true := by decide
example : allConsidered [.fixedAndEstimatedCosts,
    .financingCheaperThanAlternatives, .revenueEstimate,
    .nonCompletionRisks] = false := by decide
example : allConsidered [] = false := by decide
example : reportCountOk true 0 1 = true := by decide
example : reportCountOk true 0 0 = false := by decide
example : reportCountOk true 4 4 = true := by decide
example : reportCountOk true 4 2 = false := by decide
example : reportCountOk false 0 0 = true := by decide
example : contentsComplete mandatoryContents = true := by decide
example : contentsComplete (mandatoryContents ++
    [.otherInfo "auditor's letter"]) = true := by decide
example : contentsComplete [.proportionAndChange,
    .updatedRevenueEstimate, .repaymentDateRecord,
    .yearlyInstalmentsStatement] = false := by decide
example : contentsComplete [.otherInfo "auditor's letter"] = false := by decide
example : clauseFRequired true false = true := by decide
example : clauseFRequired false true = true := by decide
example : clauseFRequired false false = false := by decide
```

The executable checks cover the listed predicates. What the statement, the estimates and the report must say, and whether the debentures in fact complied with the adopted statement, are judgments the Regulation assigns to council and the treasurer, and they remain outside this model.
