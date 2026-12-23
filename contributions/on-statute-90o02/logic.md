# Occupiers' Liability Act decision checks

This limited decision model implements selected branches from the Rules layer, `OnLaw/OLA90Rules.lean`. Use the [Text](text.md) edition, the January 29, 2021 consolidation of the Occupiers' Liability Act, R.S.O. 1990, c. O.2, before evaluating inputs. Unknown facts stay unresolved upstream. Whether the care taken was such care as in all the circumstances of the case is reasonable under subsection 3 (1) is a fact input to this model, not an output of it: subsection 3 (2) states no list of factors, it states that the duty applies whether the danger is caused by the condition of the premises or by an activity carried on on the premises, and the model takes the danger and its source as given. The judge's findings under subsection 6.1 (6) are likewise fact inputs.

- § 1. A person is an occupier if either limb of the definition holds: the person is in physical possession of the premises, or has responsibility for and control over the condition of the premises or the activities there carried on, or control over persons allowed to enter. Neither limb, no occupier.
- § 3. The subsection 3 (1) duty is displaced only where both subsection 3 (3) conditions hold: the occupier is free to restrict, modify or exclude the duty, and does so. One condition alone leaves the duty in place. The duty is breached where it applies and the occupier did not take the reasonable care it requires.
- § 4. Risks are willingly assumed where the entrant actually willingly assumed them, or is deemed to have done so under subsection 4 (2), a person on the premises with the intention of committing, or in the commission of, a criminal act, or under one of the clause 4 (3) routes on premises listed in subsection 4 (4): (a) entry prohibited under the Trespass to Property Act; (b) no notice posted in respect of entry and entry not expressly permitted; (c) entry for a recreational activity with no fee paid for the entry or activity and no living accommodation provided by the occupier. Express permission or a posted notice defeats route (b); a fee paid or living accommodation provided defeats route (c); no route runs off listed premises. Where the risk was willingly assumed, the residual duty in subsection 4 (1) remains: the occupier must not create a danger with the deliberate intent of doing harm or damage, and must not act with reckless disregard of the entrant's presence.
- § 5. Under subsection 5 (1), the duty or liability for its breach cannot be restricted or excluded by a contract to which the person to whom the duty is owed is not a party, whether or not the occupier is bound by the contract to permit that person to enter or use the premises. Party status alone decides the bar.
- § 6. Protection from liability for damage caused by the negligence of an independent contractor needs all three subsection 6 (1) conditions: it was reasonable to entrust the work to the contractor, the occupier took the steps reasonably needed to be satisfied the contractor was competent and the work properly done, and it was reasonable that the work should have been undertaken by a contractor. Any one condition missing removes the protection. Where the protection holds, its benefit accrues to all occupiers under subsection 6 (2).
- § 6.1. For personal injury caused by snow or ice against a person listed in subsection (2), an occupier or a snow or ice contractor of the relevant period, check the notice under subsection (1): written notice of the claim, including the date, time and location of the occurrence, personally served on or sent by registered mail to at least one listed person, within 60 days after the occurrence of the injury. By subsection (7), complying notice to any one listed person counts against every listed person. The bar does not apply where the injured person died as a result of the injury (subsection (5)), or where a judge finds reasonable excuse and no prejudice to the defence (subsection (6)); both halves of that finding are required.
- § 8. A landlord owes the occupier's duty of care where the landlord is responsible under the tenancy for maintenance or repair of the premises, the danger arises from a failure in carrying out that responsibility, and, the subsection 8 (2) gate, the default is actionable at the suit of the person entitled to possession of the premises. A default that fails the gate is no default for the section.
- § 10. The Act does not apply to the Crown or a municipal corporation where it is an occupier of a public highway or a public road. Both facts are needed: a private occupier of a public highway, and the Crown or a municipality as occupier of other premises, stay under the Act, which binds the Crown under subsection 10 (1).

```lean
namespace OLA90

def isOccupier (inPhysicalPossession hasResponsibilityAndControl : Bool) : Bool :=
  inPhysicalPossession || hasResponsibilityAndControl

def dutyDisplaced (freeToRestrict didRestrict : Bool) : Bool :=
  freeToRestrict && didRestrict

def dutyApplies (freeToRestrict didRestrict : Bool) : Bool :=
  !dutyDisplaced freeToRestrict didRestrict

def dutyBreached (freeToRestrict didRestrict tookReasonableCare : Bool) : Bool :=
  dutyApplies freeToRestrict didRestrict && !tookReasonableCare

def routeA (onListedPremises entryProhibitedUnderTPA : Bool) : Bool :=
  onListedPremises && entryProhibitedUnderTPA

def routeB (onListedPremises noNoticePosted expresslyPermitted : Bool) : Bool :=
  onListedPremises && noNoticePosted && !expresslyPermitted

def routeC (onListedPremises recreationalPurpose feePaid
    accommodationProvided : Bool) : Bool :=
  onListedPremises && recreationalPurpose && !feePaid && !accommodationProvided

def willinglyAssumed (actualWilling criminalIntent inCommission
    routeAHolds routeBHolds routeCHolds : Bool) : Bool :=
  actualWilling || criminalIntent || inCommission ||
    routeAHolds || routeBHolds || routeCHolds

def residualDutyBreached (riskWillinglyAssumed deliberateIntentToHarm
    recklessDisregard : Bool) : Bool :=
  riskWillinglyAssumed && (deliberateIntentToHarm || recklessDisregard)

def restrictionBarred (personOwedIsParty : Bool) : Bool :=
  !personOwedIsParty

def contractorProtected (reasonableToEntrust stepsTaken
    reasonableWork : Bool) : Bool :=
  reasonableToEntrust && stepsTaken && reasonableWork

def noticeComplies (written includesDateTimeLocation servedOrRegisteredMail
    toListedPerson : Bool) (daysAfterInjury : Nat) : Bool :=
  written && includesDateTimeLocation && servedOrRegisteredMail &&
    toListedPerson && decide (daysAfterInjury ≤ 60)

def noticeBarred (snowIceInjury defendantListed complyingNotice injuredDied
    excuseFound noPrejudice : Bool) : Bool :=
  snowIceInjury && defendantListed && !complyingNotice && !injuredDied &&
    !(excuseFound && noPrejudice)

def landlordDuty (responsibleForMaintenance dangerFromFailure
    defaultActionable : Bool) : Bool :=
  responsibleForMaintenance && dangerFromFailure && defaultActionable

def actAppliesToCrownOccupier (crownOrMunicipal
    publicHighwayOrRoad : Bool) : Bool :=
  !(crownOrMunicipal && publicHighwayOrRoad)

end OLA90
```
