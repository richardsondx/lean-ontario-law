# O. Reg. 552/06 source correspondence and checked examples

The [Logic](logic.md) predicates are small tests of the duties stated in the [Rules layer](../../OnLaw/Reg060552Rules.lean). The cases assume the pinned O. Reg. 552/06 consolidation from January 1, 2007, with no amendments, recorded in the [Text](text.md). Append the Lean block below to the one in Logic and run Lean 4.23.0.

| Anchor | Positive and negative cases |
| --- | --- |
| § 1, the minimum | Rules dealing with all 19 Schedule 1 matters meet the minimum. Rules dealing with the 19 and one further matter still meet it. Rules with one Schedule 1 matter (mediation) left out fail, as do rules dealing with no matters and rules dealing with only the first matter. |
| § 1, establishment | Rules established and covering the minimum pass. The same coverage with no rules established fails: there are no rules to govern the proceedings. |
| § 2 | Rules available to the public pass. Established rules kept from the public fail. |
| § 3(1) | A report produced with audited financial statements included passes. A report without audited statements fails. Audited statements with no report produced fail, because the statements must be included in the report. |
| § 3(2) | A report made available to the public passes. A complete report kept from the public fails. |
| Whole Regulation | The full case passes. Each single failure breaks the whole on its own: rules not public (§ 2), a report without audited statements (§ 3(1)), a complete report kept private (§ 3(2)). |

```lean
open Reg060552
example : dealsWithMinimum schedule1 = true := by decide
example : dealsWithMinimum (.otherMatter :: schedule1) = true := by decide
example : dealsWithMinimum (schedule1.erase ScheduleMatter.mediation) = false := by decide
example : dealsWithMinimum [] = false := by decide
example : dealsWithMinimum [.applicationOfRules] = false := by decide
example : section1 true schedule1 = true := by decide
example : section1 false schedule1 = false := by decide
example : section2 true = true := by decide
example : section2 false = false := by decide
example : section3_1 true true = true := by decide
example : section3_1 true false = false := by decide
example : section3_1 false true = false := by decide
example : section3_2 true = true := by decide
example : section3_2 false = false := by decide
example : complies true schedule1 true true true true = true := by decide
example : complies true schedule1 false true true true = false := by decide
example : complies true schedule1 true true false true = false := by decide
example : complies true schedule1 true true true false = false := by decide
```

The executable checks cover the listed predicates. Whether a set of rules in fact deals with a listed matter, the appeal body's composition, jurisdiction and appeal rights under the City of Toronto Act, 2006, and the content of any annual report or financial statement remain outside this model.
