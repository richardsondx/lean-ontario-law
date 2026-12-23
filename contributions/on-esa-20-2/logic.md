# ESA section 20(2) split eating period decision checks

This limited decision model implements selected branches from the Rules layer, [`OnLaw/ESA20Rules.lean`](https://github.com/richardsondx/lean-ontario-law/blob/main/OnLaw/ESA20Rules.lean). Use the pinned source edition in `docs/esa-20-2.json` before evaluating inputs. Unknown facts stay unresolved upstream. This model does not decide general compliance with the Employment Standards Act, 2000.

- Scope. Evaluate only a covered employee in one consecutive five-hour window (300 minutes). Outside that scope the model returns no answer, matching `inScope` in the Rules file.
- ESA 2000, s. 20(2), agreement. With no agreement between the employer and the employee, the exception does not hold, however long the two breaks are.
- ESA 2000, s. 20(2), two actual periods. Each of the two eating periods must be longer than zero minutes. A zero-minute break is not one of the two periods.
- ESA 2000, s. 20(2), combined total. The two periods together must total at least 30 minutes in the window.
- ESA 2000, s. 20(2), writing. The exception works whether or not the agreement is in writing, so the decision takes no writing input at all.
- Outcome. When the exception holds in scope, the section 20(1) single eating period duty does not apply. When it does not hold, the duty stays in place.

```lean
namespace ESA20

/-- The two eating periods together, in minutes. -/
def totalMinutes (first second : Nat) : Nat := first + second

/-- The section 20(2) exception as a decision: an agreement, two actual
    eating periods, and a combined total of at least 30 minutes. The
    agreement works whether or not in writing, so there is no writing
    input. -/
def exceptionApplies (agreed : Bool) (first second : Nat) : Bool :=
  agreed && 0 < first && 0 < second && 30 ≤ totalMinutes first second

/-- Whether the section 20(1) single eating period duty still applies.
    Returns `none` outside the modelled scope: a covered employee in one
    consecutive five-hour window of 300 minutes. -/
def subsectionOneApplies (covered : Bool) (windowMinutes : Nat)
    (agreed : Bool) (first second : Nat) : Option Bool :=
  if covered && windowMinutes == 300 then
    some (! exceptionApplies agreed first second)
  else
    none

end ESA20
```
