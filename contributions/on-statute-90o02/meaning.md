# Occupiers' Liability Act source correspondence and checked examples

The [Logic](logic.md) predicates are small tests of specific branches in the Rules layer, `OnLaw/OLA90Rules.lean`. The cases assume the pinned January 29, 2021 consolidation of the Occupiers' Liability Act, R.S.O. 1990, c. O.2, identified in the [Text](text.md) record. Append the Lean block below to the one in Logic and run Lean 4.23.0.

| Anchor | Positive and negative cases |
| --- | --- |
| § 1 | Physical possession alone makes an occupier, and so does responsibility for and control alone. A person with neither limb is not an occupier. |
| § 3 (1), (3) | Free to restrict but no restriction made: the duty applies. A restriction made by an occupier who is not free to restrict: the duty applies. Both conditions together displace the duty, and where the duty is displaced there is no breach of it even when no reasonable care was taken. Where the duty applies and no reasonable care was taken, it is breached. |
| § 4 (3) (a), (b) | Entry onto listed premises prohibited under the Trespass to Property Act is deemed willing assumption. Route (b) holds on listed premises with no notice posted and no express permission; it fails where entry was expressly permitted, and where a notice was posted. No clause (3) route runs off listed premises. |
| § 4 (3) (c) | Recreational entry onto listed premises with no fee paid and no living accommodation provided is deemed willing assumption. The same entry with a fee paid for the entry or activity fails route (c), and so does the same entry with living accommodation provided by the occupier. |
| § 4 (1), (2) | An entrant on the premises intending to commit a criminal act is deemed to have willingly assumed all risks, on any premises. An ordinary entrant, nothing actual, criminal or listed, is deemed by nothing. Where the risk was willingly assumed, an occupier who created a danger with deliberate intent to do harm breaches the residual duty, and so does an occupier who acted with reckless disregard; an occupier who did neither does not. |
| § 5 (1) | A restriction or exclusion in a contract the person to whom the duty is owed is not a party to is barred, whether or not the occupier is bound by the contract to permit entry. A person who is a party to the contract is outside subsection 5 (1). |
| § 6 (1) | All three conditions hold: the occupier is protected from liability for the independent contractor's negligence. Any one condition missing, entrusting not reasonable, steps not taken, or the work not reasonable for a contractor, removes the protection. |
| § 6.1 (1) | Written notice including the date, time and location, personally served or sent by registered mail to a listed person on day 60 after the injury, complies. The same notice on day 61 does not. An unwritten notice does not comply however quickly it is given, and neither does a notice that omits the date, time and location, or one not given to a listed person. |
| § 6.1 (1), (5), (6), (7) | No complying notice, no death and no excuse finding: the action is barred. Complying notice given to one listed person removes the bar for every listed defendant, including one who never received it. Death of the injured person from the injury removes the bar. A judge's finding of reasonable excuse with no prejudice to the defence removes the bar; excuse with prejudice leaves the bar standing. A defendant who is not a listed person is outside the bar. |
| § 8 (1), (2) | All three facts hold: the landlord owes the occupier's duty of care. A default not actionable at the suit of the person entitled to possession is no default for the section, so the duty does not arise from it. A landlord with no maintenance or repair responsibility under the tenancy, and a danger that did not arise from a failure in that responsibility, are each outside subsection 8 (1). |
| § 10 (2) | The Crown as occupier of a public highway is outside the Act. A private occupier of a public highway stays under the Act, and so does the Crown as occupier of other premises. |

```lean
open OLA90

example : isOccupier true false = true := by decide
example : isOccupier false true = true := by decide
example : isOccupier false false = false := by decide

theorem dutySurvivesFreeAlone (didRestrict : Bool) :
    dutyApplies true didRestrict = !didRestrict := by
  cases didRestrict <;> rfl
theorem dutySurvivesRestrictionAlone (freeToRestrict : Bool) :
    dutyApplies freeToRestrict true = !freeToRestrict := by
  cases freeToRestrict <;> rfl
example : dutyApplies true true = false := by decide
example : dutyBreached false false false = true := by decide
example : dutyBreached false false true = false := by decide
example : dutyBreached true true false = false := by decide

example : routeA true true = true := by decide
example : routeA false true = false := by decide
example : routeB true true false = true := by decide
example : routeB true true true = false := by decide
example : routeB true false false = false := by decide
example : routeC true true false false = true := by decide
example : routeC true true true false = false := by decide
example : routeC true true false true = false := by decide

example : willinglyAssumed false true false false false false = true := by decide
example : willinglyAssumed false false false true false false = true := by decide
example : willinglyAssumed false false false false false false = false := by decide
example : residualDutyBreached true true false = true := by decide
example : residualDutyBreached true false true = true := by decide
example : residualDutyBreached true false false = false := by decide
example : residualDutyBreached false true false = false := by decide

example : restrictionBarred false = true := by decide
example : restrictionBarred true = false := by decide

example : contractorProtected true true true = true := by decide
example : contractorProtected false true true = false := by decide
example : contractorProtected true false true = false := by decide
example : contractorProtected true true false = false := by decide

example : noticeComplies true true true true 60 = true := by decide
example : noticeComplies true true true true 61 = false := by decide
example : noticeComplies false true true true 30 = false := by decide
example : noticeComplies true false true true 30 = false := by decide
example : noticeComplies true true true false 30 = false := by decide

theorem complyingNoticeRemovesBar (defendantListed injuredDied
    excuseFound noPrejudice : Bool) :
    noticeBarred true defendantListed true injuredDied excuseFound
      noPrejudice = false := by
  cases defendantListed <;> cases injuredDied <;> cases excuseFound <;>
    cases noPrejudice <;> rfl
example : noticeBarred true true false false false false = true := by decide
example : noticeBarred true true false true false false = false := by decide
example : noticeBarred true true false false true true = false := by decide
example : noticeBarred true true false false true false = true := by decide
example : noticeBarred true false false false false false = false := by decide

example : landlordDuty true true true = true := by decide
example : landlordDuty true true false = false := by decide
example : landlordDuty false true true = false := by decide
example : landlordDuty true false true = false := by decide

example : actAppliesToCrownOccupier true true = false := by decide
example : actAppliesToCrownOccupier true false = true := by decide
example : actAppliesToCrownOccupier false true = true := by decide
```

The executable checks cover the listed predicates. Whether care was reasonable in all the circumstances under subsection 3 (1), the contents of subsection 5 (2) and 5 (3) beyond the subsection 5 (1) bar, the forwarding duties in subsections 6.1 (3) and (4), the contract and tenancy date rules in sections 7, 8 (4) and 11, the Acts this Act points to, and sections 2 and 9, which preserve other law and state no decidable rule of their own, remain outside this model.
