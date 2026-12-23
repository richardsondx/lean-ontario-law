# O. Reg. 371/02 source correspondence and checked examples

The [Logic](logic.md) predicate is a small test of the one prescription in section 1 of O. Reg. 371/02, as encoded in the [Rules file](../../OnLaw/Reg020371Rules.lean). The cases assume the pinned consolidation, from February 8, 2017, in English and in French. The French text prescribes le gaz naturel for l'alinéa 46.2 (1) a) de la Loi, the same fuel for the same clause. Append the Lean block below to the one in Logic and run Lean 4.23.0.

| Anchor | Positive and negative cases |
| --- | --- |
| § 1 | Natural gas passes the check: it is the one type of fuel section 1 prescribes for the purpose of clause 46.2 (1) (a) of the Electricity Act, 1998. Coal fails the check, and oil and wood fail the same way: this section does not prescribe them. |
| § 1, whole prescription | The prescription list has exactly one entry. No fuel other than natural gas is prescribed by this Regulation, in English or in French. |

```lean
open Reg020371
example : prescribed .naturalGas = true := by decide
example : prescribed .coal = false := by decide
example : prescribed .oil = false := by decide
example : prescribed .wood = false := by decide
example : prescribedFuels = [FuelType.naturalGas] := by decide
example : prescribedFuels.length = 1 := by decide
```

The executable checks cover the listed predicate. What clause 46.2 (1) (a) of the Electricity Act, 1998 does with a prescribed type of fuel, and any type of fuel prescribed by another instrument, remain outside this model.
