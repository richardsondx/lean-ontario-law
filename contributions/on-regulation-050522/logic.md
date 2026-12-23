# O. Reg. 522/05 residential construction arbitration decision checks

This limited decision model implements selected branches from the Rules layer, `OnLaw/Reg050522Rules.lean`. Use the [Text](text.md) edition, the June 11, 2012 consolidation of O. Reg. 522/05. Unknown facts stay unresolved upstream. This model does not decide whether a matter is necessary to conclude a collective agreement, and it does not make the arbitrator's classification calls.

- Section 1. Check both facts: an arbitrator appointed under section 150.4 of the Labour Relations Act, 1995, and no agreement between the parties on the method of arbitration. Either fact missing takes the case out of the Regulation. Section 150.4 itself is in the Act and outside this model.
- Subsection 2 (1). Count the first day in days after the appointment day. Seven or fewer meets the outer limit for convening the parties. The "as soon as possible" duty has no decidable test and is not checked here.
- Subsection 2 (2). The joint written statement of matters agreed before the appointment is always due on or before the first day. Count a second filing, both parties' final written offers, only when monetary items are in dispute.
- Subsection 3 (1) and section 4. Take the classification from the arbitrator. A monetary item goes to mediation-final offer selection under subsection 4 (1); any other item goes to mediation-arbitration under subsection 4 (2).
- Section 5. Keep the two award deadlines separate: seven days after the first day for monetary items under subsection 5 (1), 30 days for the remaining items under subsection 5 (2). Which deadline applies follows the subsection 3 (1) classification.
- Subsection 3 (6). Execution of a new collective agreement before the arbitration is completed triggers the duty to notify the arbitrator. Termination of the proceedings waits until that agreement comes into force. Check the two facts separately.
- Subsection 6 (4). Evaluate this branch only after the arbitrator has given the documents under subsection 6 (3). One party's failure to execute within seven days is enough to bring the documents into force as though executed. Both parties executing in time keeps the deeming rule off.

```lean
namespace Reg050522

/-- Section 1: the Regulation applies when an arbitrator has been appointed
    under section 150.4 of the Act and the parties do not agree on the
    method of arbitration. -/
def applies (appointed agreedMethod : Bool) : Bool :=
  appointed && !agreedMethod

/-- Subsection 2 (1): the first day, counted in days after the appointment
    day, meets the outer limit when it is no more than seven. -/
def conveneInTime (daysAfterAppointment : Nat) : Bool :=
  daysAfterAppointment ≤ 7

/-- Subsection 2 (2): how many filings are due on or before the first day.
    The joint written statement is always due; the final written offers are
    due only when monetary items are in dispute. -/
def filingsDue (monetaryItemsInDispute : Bool) : Nat :=
  if monetaryItemsInDispute then 2 else 1

/-- The two methods section 4 names. -/
inductive Method
  | finalOfferSelection
  | mediationArbitration
  deriving DecidableEq

/-- Section 4: the method for one item, given whether the arbitrator
    classifies it as a monetary item under subsection 3 (1). -/
def methodFor (monetary : Bool) : Method :=
  if monetary then .finalOfferSelection else .mediationArbitration

/-- Section 5: an award made `d` days after the first day is in time when
    it is within seven days for a monetary item, or 30 days for a
    remaining item. -/
def awardInTime (monetary : Bool) (daysAfterFirstDay : Nat) : Bool :=
  daysAfterFirstDay ≤ (if monetary then 7 else 30)

/-- Subsection 3 (6): the proceedings are terminated when the parties
    executed a new agreement before the arbitration was completed and
    that agreement has come into force. -/
def terminated (executedBeforeCompletion inForce : Bool) : Bool :=
  executedBeforeCompletion && inForce

/-- Subsection 6 (4): once the arbitrator has given the documents to the
    parties, they come into force as though executed when at least one
    party did not execute within seven days. Returns `none` when the
    arbitrator never gave the documents, since subsection 6 (4) is then
    not reached. -/
def deemedInForce (gaveDocuments partyAExecuted partyBExecuted : Bool) :
    Option Bool :=
  if gaveDocuments then some (!partyAExecuted || !partyBExecuted) else none

end Reg050522
```
