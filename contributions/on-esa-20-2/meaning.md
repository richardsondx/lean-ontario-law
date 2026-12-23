# ESA section 20(2) source correspondence and checked examples

The [Logic](logic.md) predicates are small tests of specific branches in the Rules layer, [`OnLaw/ESA20Rules.lean`](https://github.com/richardsondx/lean-ontario-law/blob/main/OnLaw/ESA20Rules.lean). The cases assume the pinned source edition in `docs/esa-20-2.json`, combined block hash `205f331daf697e361a8bcd09dbf59e11d9d78e607534f48c39afea5ed48e3075`. Append the Lean block below to the one in Logic and run Lean 4.23.0.

| Anchor | Positive and negative cases |
| --- | --- |
| ESA 2000, s. 20(2), agreement | An agreed split of 15 minutes plus 15 minutes takes the section 20(1) duty away. The same split with no agreement leaves the duty in place. |
| ESA 2000, s. 20(2), two actual periods | Twenty minutes plus ten minutes meets the exception. A first period of zero minutes fails, even when the second period is 30 minutes. |
| ESA 2000, s. 20(2), combined total | Fifteen minutes plus fifteen minutes meets the 30 minute total exactly. Ten minutes plus ten minutes totals 20 and falls short. |
| Scope, Rules file `inScope` | A covered employee in a 300 minute window gets a decision. An uncovered employee, or a window of any other length, returns no answer. |

```lean
open ESA20
example : exceptionApplies true 15 15 = true := by decide
example : exceptionApplies true 20 10 = true := by decide
example : exceptionApplies true 10 10 = false := by decide
example : exceptionApplies true 0 30 = false := by decide
example : exceptionApplies false 15 15 = false := by decide
theorem no_agreement_no_exception (first second : Nat) :
    exceptionApplies false first second = false := by
  simp [exceptionApplies]
example : subsectionOneApplies true 300 true 15 15 = some false := by decide
example : subsectionOneApplies true 300 false 15 15 = some true := by decide
example : subsectionOneApplies true 300 true 10 10 = some true := by decide
example : subsectionOneApplies false 300 true 15 15 = none := by decide
example : subsectionOneApplies true 240 true 15 15 = none := by decide
```

The executable checks cover the listed predicates. Whether an employee is covered by the Act, when inside the window the two periods fall, and every other eating period rule in the Act remain outside this model.
