# O. Reg. 371/02 prescribed fuel decision check

This limited decision model implements the one prescription in the [Rules file](../../OnLaw/Reg020371Rules.lean) for Ontario Regulation 371/02, TORONTO LAND USE - SECTION 46.2 OF THE ACT, under the Electricity Act, 1998. Use the [Text](text.md) edition: the consolidation from February 8, 2017, legislative history 43/17 only. Section 1 is the whole Regulation. Unknown facts stay unresolved upstream.

- § 1. Check the fuel type against the one entry section 1 prescribes. Natural gas is prescribed as a type of fuel for the purpose of clause 46.2 (1) (a) of the Electricity Act, 1998. Any other fuel type is not prescribed by this Regulation. What clause 46.2 (1) (a) does with a prescribed fuel type is stated by the Act, not by this Regulation, and stays outside this check. A fuel type prescribed by another instrument is also outside this check: not prescribed here means only that section 1 does not prescribe it.

```lean
namespace Reg020371

/-- Types of fuel. Section 1 names `naturalGas` only. The other
    constructors are fuels the section could have named and did not;
    they are in the model so the negative side can be decided. -/
inductive FuelType
  | naturalGas
  | coal
  | oil
  | wood
  deriving DecidableEq, Repr

/-- Section 1's prescription as data: the list of prescribed types
    of fuel has one entry, as in the Rules file. -/
def prescribedFuels : List FuelType :=
  [FuelType.naturalGas]

/-- The decision check: is this type of fuel prescribed by section 1
    for the purpose of clause 46.2 (1) (a) of the Electricity Act,
    1998? This decides membership in `prescribedFuels`. -/
def prescribed (f : FuelType) : Bool :=
  match f with
  | .naturalGas => true
  | .coal => false
  | .oil => false
  | .wood => false

end Reg020371
```
