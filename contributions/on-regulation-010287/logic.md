# O. Reg. 287/01 building services decision checks

This limited decision model implements selected branches from the Rules layer, [`OnLaw/Reg010287Rules.lean`](../../OnLaw/Reg010287Rules.lean). Use the [Text](text.md) edition (consolidation from September 30, 2005, last amendment 533/05) and determine the facts for one service or one employee before evaluating inputs. Unknown facts stay unresolved upstream. This Regulation only prescribes: it fills in the Act's "building services" definition, the clause 75 (4) (b) list, and the subsection 77 (1) and (2) information lists. This model decides nothing under the Employment Standards Act, 2000 itself, and sections 4 and 5 carry no operative rule in either language, so nothing in them is modelled.

- § 1. Check the intended-to-relate-only-to-the-building condition. A listed service (parking garage or lot, concession stand, or property management) that is intended to relate only to the building is prescribed as a service for a building. The same service not so intended is not prescribed, whichever kind it is.
- § 2 (1). Evaluate the four prescribed-employee paragraphs separately. Paragraphs 1 and 2 both require the employee's work to have included providing building services at the premises. Paragraph 1 then needs the duties not performed primarily at the premises during the 13 weeks before the changeover date. Paragraph 2 needs both: not actively at work immediately before the changeover date, and duties not performed primarily at the premises during the most recent 13 weeks of active employment. Paragraph 3 is a count: fewer than 13 weeks at the premises in the 26-week window. Paragraph 4 needs both a refusal and an offer reasonable in the circumstances. Any one paragraph makes the employee prescribed, and with respect to a prescribed employee the new provider is not required to comply with Part XV of the Act. An employee who meets no paragraph gets no exemption from this Regulation.
- § 2 (2). Whether the replaced provider's terms and conditions at the request date must be taken into account, in deciding whether an offer is reasonable, turns on one fact: the new provider requested information under subsection 77 (1) of the Act. The Regulation names no condition on other circumstances.
- §§ 2 (3) and 2 (4), and §§ 3 (4) and 3 (5). Calculate the 26-week window after removing any period of temporary discontinuation of building services at the premises and any period of leave under Part XIV of the Act. The exclusions never lengthen the window past 26 weeks.
- §§ 3 (1) and 3 (2). The subsection 77 (1) information list is the eight items in subsection 3 (1). The subsection 77 (2) list is the same eight plus the employee's name, residential address and telephone number. The identity item is not one of the subsection 77 (1) items.
- § 3 (3). If the employee's hours of work vary from week to week, the regular work day and work week hours item does not apply, and the number of non-overtime hours for each week worked in the 13 weeks before the request date is required instead. If the hours do not vary, the regular item applies and no substitute is required.

```lean
namespace Reg010287

/-- Section 1: a listed service is prescribed as a service for a
    building exactly when it is intended to relate only to the
    building. The kind of service is recorded upstream; all three
    kinds in section 1 carry the same condition. -/
def prescribedService (relatesOnlyToBuilding : Bool) : Bool :=
  relatesOnlyToBuilding

/-- Paragraph 1 of subsection 2 (1): the work included building
    services at the premises, but the duties were not performed
    primarily at the premises during the 13 weeks before the
    changeover date. -/
def para1 (servicesAtPremises primarilyLast13 : Bool) : Bool :=
  servicesAtPremises && !primarilyLast13

/-- Paragraph 2 of subsection 2 (1): the work included building
    services at the premises, the employee was not actively at work
    immediately before the changeover date, and the duties were not
    performed primarily at the premises during the most recent 13
    weeks of active employment. -/
def para2 (servicesAtPremises activelyAtWork primarilyRecentActive13 : Bool) : Bool :=
  servicesAtPremises && !activelyAtWork && !primarilyRecentActive13

/-- Paragraph 3 of subsection 2 (1): the duties were performed at
    the premises for fewer than 13 weeks during the 26-week period
    before the changeover date. -/
def para3 (weeksAtPremises : Nat) : Bool :=
  weeksAtPremises < 13

/-- Paragraph 4 of subsection 2 (1): the employee refuses an offer
    of employment with the new provider that is reasonable in the
    circumstances. -/
def para4 (refusedOffer offerReasonable : Bool) : Bool :=
  refusedOffer && offerReasonable

/-- Subsection 2 (1): the employee is one of the prescribed
    employees when at least one of the four paragraphs applies. -/
def prescribedEmployee (p1 p2 p3 p4 : Bool) : Bool :=
  p1 || p2 || p3 || p4

/-- The outcome subsection 2 (1) states: with respect to a
    prescribed employee, a new provider is not required to comply
    with Part XV of the Act. -/
def partXVExempt (p1 p2 p3 p4 : Bool) : Bool :=
  prescribedEmployee p1 p2 p3 p4

/-- Subsection 2 (2): the replaced provider's terms and conditions
    at the request date must be taken into account exactly when the
    new provider requested information under subsection 77 (1) of
    the Act. -/
def replacedTermsMustBeConsidered (infoRequested : Bool) : Bool :=
  infoRequested

/-- Subsections 2 (3) and 2 (4), and 3 (4) and 3 (5): the length of
    the 26-week window after the two exclusions, in weeks. -/
def adjustedWindowWeeks (discontinuedWeeks leaveWeeks : Nat) : Nat :=
  26 - discontinuedWeeks - leaveWeeks

/-- Subsection 3 (2): the identity item (the employee's name,
    residential address and telephone number) is required when the
    information is given for subsection 77 (2) of the Act, and is
    not one of the subsection 77 (1) items. -/
def identityItemRequired (under77_2 : Bool) : Bool :=
  under77_2

/-- Subsection 3 (3): the regular work day and work week hours item
    applies exactly when the hours do not vary from week to week. -/
def regularHoursItemApplies (hoursVary : Bool) : Bool :=
  !hoursVary

/-- Subsection 3 (3): the substitute weekly non-overtime hours are
    required exactly when the hours vary from week to week. -/
def weeklyNonOvertimeRequired (hoursVary : Bool) : Bool :=
  hoursVary

end Reg010287
```
