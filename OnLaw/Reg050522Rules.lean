/-
  Ontario Regulation 522/05, ARBITRATION -- RESIDENTIAL SECTOR OF THE
  CONSTRUCTION INDUSTRY, under the Labour Relations Act, 1995. Rules
  layer for block on-regulation-050522.

  Pinned scope: docs/scope-review.json in this repository, revision
  560dff10283443a7f5847fc14bda3a6a9c0ccd5e, instrument
  regulation/050522, sections 1, 2, 3, 4, 5, 6 and 7 in English and in
  French, status needs-reading. Structural evidence:
  Gen/en-regulations-03.lean and Gen/fr-regulations-02.lean.

  Source text fetched from e-Laws on Dec 23, 2026:
  English: https://www.ontario.ca/laws/api/v2/legislation/en/doc-search/regulation/050522
  JSON sha256 90de166c44755c686f4d06b577f6b957dc0ecb5019c5f22010a200c2589de516.
  French: https://www.ontario.ca/laws/api/v2/legislation/fr/doc-search/reglement/050522
  JSON sha256 9accd68e39969a3c2d0167d8e9ecd0952a9a67dae538d0f431d8681ff6c8bd1f.
  Consolidation period: from June 11, 2012. Legislative history: one
  amending regulation only, 146/12.
  Parent Act: Labour Relations Act, 1995, S.O. 1995, c. 1, Sched. A.

  What is modelled: section 1 (when this Regulation applies), section 2
  (the seven-day deadline for convening the parties, and the two
  filings due on or before the first day), section 3 (the arbitrator's
  exclusive jurisdiction, including the classification of monetary
  items; remaining seized; the mediation duty; written notice of
  matters agreed after the appointment; and termination of the
  proceedings when the parties settle), section 4 (the method of
  arbitration for each kind of item), section 5 (the two award
  deadlines), and section 6 (execution of the agreement documents, the
  extension cap, the arbitrator preparing the documents when the
  parties do not, and the documents coming into force as though
  executed when a party fails to execute).

  What is not modelled: section 3 (4) grants the powers of an
  arbitrator under subsection 48 (12) of the Act, subject to this
  Regulation; those powers are stated by the Act, not by this
  Regulation, so the grant is recorded below as data only. Section 7
  carries no operative text in the consolidation: it is marked omitted
  (revokes other Regulations), so no rule is encoded for it, and the
  revocation itself would have to be read in the as-made version.
  Section 150.4 of the Act, under which the arbitrator is appointed,
  is in the Act and outside this model. The "as soon as possible" duty
  in subsection 2 (1) is recorded in the comment there; only its
  seven-day outer limit is decidable, so only the limit is encoded.
  Where the text leaves a call to the arbitrator (whether a matter is
  necessary, whether an item is monetary), the model takes the
  arbitrator's determination as an input, exactly as the text assigns
  the call to the arbitrator.

  English and French agree in substance in every section: the same
  seven sections, the same seven-day, 30-day and seven-day periods, and
  the same two methods in section 4 (médiation-arbitrage des
  propositions finales for monetary items, médiation-arbitrage for the
  rest). One citation label difference, not a difference in operative
  text: the English consolidation cites each section to O. Reg. 522/05
  itself, while the French consolidation cites sections 1 to 6 to
  O. Reg. 146/12, s. 1, and section 7 to O. Reg. 522/05, s. 7.
-/

namespace OnLaw.Reg050522Rules

/-- The pinned scope revision for on-regulation-050522, from docs/scope-review.json. -/
def scopeRevision : String :=
  "560dff10283443a7f5847fc14bda3a6a9c0ccd5e"

example : scopeRevision = "560dff10283443a7f5847fc14bda3a6a9c0ccd5e" := rfl

/-- SHA-256 of the English e-Laws JSON document fetched Dec 23, 2026. -/
def sourceHashEn : String :=
  "90de166c44755c686f4d06b577f6b957dc0ecb5019c5f22010a200c2589de516"

/-- SHA-256 of the French e-Laws JSON document fetched Dec 23, 2026. -/
def sourceHashFr : String :=
  "9accd68e39969a3c2d0167d8e9ecd0952a9a67dae538d0f431d8681ff6c8bd1f"

example : sourceHashEn = "90de166c44755c686f4d06b577f6b957dc0ecb5019c5f22010a200c2589de516" := rfl
example : sourceHashFr = "9accd68e39969a3c2d0167d8e9ecd0952a9a67dae538d0f431d8681ff6c8bd1f" := rfl

/-! ## Section 1: application of the Regulation

Section 1: this Regulation applies if an arbitrator has been
appointed under section 150.4 of the Act and the parties do not agree
upon the method of arbitration for the purposes of that section. The
French text agrees. Section 150.4 itself is in the Act, outside this
model; the appointment is an input. -/

/-- The two facts section 1 turns on. -/
structure ApplicationFacts where
  arbitratorAppointed150_4 : Bool
  partiesAgreeOnMethod : Bool

/-- Section 1: the Regulation applies exactly when an arbitrator has
    been appointed under section 150.4 of the Act and the parties do
    not agree upon the method of arbitration. -/
def regulationApplies (f : ApplicationFacts) : Prop :=
  f.arbitratorAppointed150_4 = true ∧ f.partiesAgreeOnMethod = false

/-- Appointed, and no agreed method: the Regulation applies. -/
theorem applies_when_appointed_and_no_agreement (f : ApplicationFacts) :
    f.arbitratorAppointed150_4 = true → f.partiesAgreeOnMethod = false →
    regulationApplies f :=
  fun h1 h2 => ⟨h1, h2⟩

/-- With no appointment under section 150.4, the Regulation does not
    apply, whether or not the parties agree on a method. -/
theorem no_appointment_no_application (f : ApplicationFacts) :
    f.arbitratorAppointed150_4 = false → ¬ regulationApplies f := by
  intro h happ
  unfold regulationApplies at happ
  rw [h] at happ
  exact Bool.noConfusion happ.1

/-- If the parties do agree upon the method of arbitration, the
    Regulation does not apply, even after an appointment. -/
theorem agreed_method_no_application (f : ApplicationFacts) :
    f.partiesAgreeOnMethod = true → ¬ regulationApplies f := by
  intro h happ
  unfold regulationApplies at happ
  rw [h] at happ
  exact Bool.noConfusion happ.2

/-- The section 1 case: appointed, no agreed method. -/
example : regulationApplies ⟨true, false⟩ := ⟨rfl, rfl⟩

/-- Boundary: an agreed method takes the case out of section 1. -/
example : ¬ regulationApplies ⟨true, true⟩ := by
  intro h
  exact Bool.noConfusion h.2

/-- Boundary: no appointment takes the case out of section 1. -/
example : ¬ regulationApplies ⟨false, false⟩ := by
  intro h
  exact Bool.noConfusion h.1

/-! ## Subsection 2 (1): convening the parties

Subsection 2 (1): the arbitrator shall convene the parties to begin
the proceeding as soon as possible after being appointed and no later
than seven days after that day. The "as soon as possible" duty has no
decidable test; the seven-day outer limit is the rule encoded here.
The French text agrees. -/

/-- Subsection 2 (1): the outer limit for the first day, in days
    after the appointment day. -/
def conveneDeadlineDays : Nat := 7

/-- Subsection 2 (1): a first day `d` days after the appointment day
    meets the outer limit exactly when `d` is no more than seven. -/
def conveneComplies (daysAfterAppointment : Nat) : Prop :=
  daysAfterAppointment ≤ conveneDeadlineDays

/-- The encoded limit is the seven days of the text. -/
theorem convene_limit_is_seven : conveneDeadlineDays = 7 := rfl

/-- Boundary: a first day seven days after the appointment is within
    the limit. -/
theorem convene_seven_days_complies : conveneComplies 7 := by decide

/-- Boundary: a first day eight days after the appointment is past
    the limit. -/
theorem convene_eight_days_too_late : ¬ conveneComplies 8 := by decide

/-- The first day itself, zero days after the appointment, complies. -/
example : conveneComplies 0 := by decide

/-! ## Subsection 2 (2): the filings due on or before the first day

Subsection 2 (2): on or before the first day of the proceeding,
(a) the parties shall file with the arbitrator a joint written
statement setting out the matters on which they reached agreement
before the arbitrator was appointed; and (b) if there are monetary
items in dispute between the parties, both parties shall file with
the arbitrator final written offers on those monetary items. The
French text agrees. -/

/-- One filing subsection 2 (2) can require. -/
inductive FilingDuty where
  | jointStatementOfAgreedMatters
  | finalWrittenOffersOnMonetaryItems
  deriving DecidableEq, Repr

/-- Subsection 2 (2): the filings due. The joint written statement is
    always due; the final written offers are due exactly when there
    are monetary items in dispute. -/
def filingDuties (monetaryItemsInDispute : Bool) : List FilingDuty :=
  if monetaryItemsInDispute then
    [FilingDuty.jointStatementOfAgreedMatters,
     FilingDuty.finalWrittenOffersOnMonetaryItems]
  else
    [FilingDuty.jointStatementOfAgreedMatters]

/-- The joint written statement is due whether or not there are
    monetary items in dispute. -/
theorem joint_statement_always_required (b : Bool) :
    FilingDuty.jointStatementOfAgreedMatters ∈ filingDuties b := by
  cases b <;> decide

/-- The final written offers are due exactly when there are monetary
    items in dispute. -/
theorem offers_required_iff_monetary (b : Bool) :
    FilingDuty.finalWrittenOffersOnMonetaryItems ∈ filingDuties b ↔ b = true := by
  cases b <;> decide

/-- With monetary items in dispute, two filings are due. -/
example : (filingDuties true).length = 2 := rfl

/-- With no monetary items in dispute, one filing is due. -/
example : (filingDuties false).length = 1 := rfl

/-- Boundary: no monetary items, so no final offers filing is due. -/
example : FilingDuty.finalWrittenOffersOnMonetaryItems ∉ filingDuties false := by decide

/-! ## Subsection 3 (1): exclusive jurisdiction, and the classification

Subsection 3 (1): the arbitrator has the exclusive jurisdiction to
determine all matters that he or she considers necessary to conclude
a new collective agreement, including whether a matter in dispute is
a monetary item. The classification call is the arbitrator's; the
model records it as the arbitrator's input and states that the
Regulation's own later rules (the method in section 4, the award
deadline in section 5) run on that classification. The French text
agrees. -/

/-- One matter in dispute, with the classification subsection 3 (1)
    assigns to the arbitrator. -/
structure DisputeItem where
  arbitratorClassifiesMonetary : Bool

/-- Subsection 3 (1): an item counts as a monetary item under this
    Regulation exactly when the arbitrator so determines. -/
def isMonetaryItem (i : DisputeItem) : Prop :=
  i.arbitratorClassifiesMonetary = true

/-- The classification the Regulation uses is the arbitrator's
    classification, stated both ways. -/
theorem classification_is_arbitrators (i : DisputeItem) :
    isMonetaryItem i ↔ i.arbitratorClassifiesMonetary = true := Iff.rfl

/-- An item the arbitrator classifies as monetary is a monetary item. -/
example : isMonetaryItem ⟨true⟩ := rfl

/-- An item the arbitrator does not classify as monetary is not one. -/
example : ¬ isMonetaryItem ⟨false⟩ := by
  intro h
  exact Bool.noConfusion h

/-! ## Subsection 3 (2): the arbitrator remains seized

Subsection 3 (2): the arbitrator remains seized of and may deal with
all matters within his or her jurisdiction until the new collective
agreement between the parties is in force. The French text agrees. -/

/-- Subsection 3 (2): the arbitrator remains seized exactly while
    the new collective agreement is not yet in force. -/
def remainsSeized (newAgreementInForce : Bool) : Prop :=
  newAgreementInForce = false

/-- While the new agreement is not in force, the arbitrator remains
    seized. -/
theorem seized_while_agreement_not_in_force : remainsSeized false := rfl

/-- Once the new agreement is in force, subsection 3 (2) no longer
    keeps the arbitrator seized. -/
theorem not_seized_once_agreement_in_force : ¬ remainsSeized true := by
  intro h
  exact Bool.noConfusion h

/-! ## Subsection 3 (3): the mediation duty

Subsection 3 (3): the arbitrator shall try to assist the parties
through mediation to settle any matter that he or she considers
necessary to conclude the collective agreement. The duty the
subsection states runs on the matters the arbitrator considers
necessary; for other matters the subsection states no duty. The
French text agrees. -/

/-- Subsection 3 (3): the mediation duty the subsection states, for
    one matter, given the arbitrator's view of whether the matter is
    necessary to conclude the collective agreement. -/
def mediationDuty (arbitratorConsidersNecessary : Bool) : Prop :=
  arbitratorConsidersNecessary = true

/-- For a matter the arbitrator considers necessary, subsection 3 (3)
    states the duty to try to assist through mediation. -/
theorem mediation_duty_when_necessary : mediationDuty true := rfl

/-- For a matter the arbitrator does not consider necessary,
    subsection 3 (3) states no mediation duty. -/
theorem no_mediation_duty_stated_when_not_necessary : ¬ mediationDuty false := by
  intro h
  exact Bool.noConfusion h

/-! ## Subsection 3 (4): the arbitrator's powers, recorded as data

Subsection 3 (4): subject to this Regulation, the arbitrator has the
powers of an arbitrator under subsection 48 (12) of the Act. The
powers themselves are stated by the Act, not by this Regulation, so
the grant is recorded here as data and no rule is encoded for it. The
French text agrees. -/

/-- The subsection 3 (4) grant, in the section's own terms. -/
def powersSource : String :=
  "the powers of an arbitrator under subsection 48 (12) of the Act, subject to this Regulation"

example : powersSource =
  "the powers of an arbitrator under subsection 48 (12) of the Act, subject to this Regulation" := rfl

/-! ## Subsection 3 (5): notice of matters agreed after the appointment

Subsection 3 (5): the parties may at any time notify the arbitrator
in writing as to matters on which they reach agreement after the
appointment of the arbitrator. The notice the subsection describes is
a written one. The French text agrees. -/

/-- Subsection 3 (5): the permission, for one notice, is a permission
    to notify in writing. -/
def writtenNoticePermitted (inWriting : Bool) : Prop :=
  inWriting = true

/-- A written notice of a post-appointment agreement is the notice
    subsection 3 (5) permits. -/
theorem written_notice_permitted : writtenNoticePermitted true := rfl

/-- An unwritten notice is not the notice subsection 3 (5) describes. -/
theorem unwritten_notice_not_the_described_notice :
    ¬ writtenNoticePermitted false := by
  intro h
  exact Bool.noConfusion h

/-! ## Subsection 3 (6): the parties settle before the arbitration ends

Subsection 3 (6): if the parties execute a new collective agreement
before the arbitration is completed, they shall so notify the
arbitrator and the arbitration proceedings are terminated when the
collective agreement comes into force. The French text agrees. -/

/-- The facts subsection 3 (6) turns on. -/
structure SettlementFacts where
  executedNewAgreementBeforeCompletion : Bool
  newAgreementInForce : Bool

/-- Subsection 3 (6), first half: executing a new agreement before
    the arbitration is completed triggers the duty to notify the
    arbitrator. -/
def mustNotifyArbitrator (f : SettlementFacts) : Prop :=
  f.executedNewAgreementBeforeCompletion = true

/-- Subsection 3 (6), second half: the proceedings are terminated
    when the agreement the parties executed comes into force. -/
def proceedingsTerminated (f : SettlementFacts) : Prop :=
  f.executedNewAgreementBeforeCompletion = true ∧ f.newAgreementInForce = true

/-- Execution before completion, with the agreement now in force,
    terminates the proceedings. -/
theorem terminated_when_settlement_in_force (f : SettlementFacts) :
    f.executedNewAgreementBeforeCompletion = true → f.newAgreementInForce = true →
    proceedingsTerminated f :=
  fun h1 h2 => ⟨h1, h2⟩

/-- Executed but not yet in force: the duty to notify has arisen, and
    the proceedings are not yet terminated. -/
theorem not_terminated_until_in_force (f : SettlementFacts) :
    f.executedNewAgreementBeforeCompletion = true → f.newAgreementInForce = false →
    mustNotifyArbitrator f ∧ ¬ proceedingsTerminated f := by
  intro h1 h2
  constructor
  · exact h1
  · intro ht
    rw [h2] at ht
    exact Bool.noConfusion ht.2

/-- The full subsection 3 (6) case. -/
example : proceedingsTerminated ⟨true, true⟩ := ⟨rfl, rfl⟩

/-- Boundary: no settlement, so no termination under subsection 3 (6),
    even if some other agreement is in force. -/
example : ¬ proceedingsTerminated ⟨false, true⟩ := by
  intro h
  exact Bool.noConfusion h.1

/-! ## Section 4: the method of arbitration

Subsection 4 (1): the method of arbitration for the monetary items in
dispute shall be mediation-final offer selection. Subsection 4 (2):
the method of arbitration for the other items in dispute shall be
mediation-arbitration. The classification that selects the method is
the arbitrator's, under subsection 3 (1). The French text agrees:
médiation-arbitrage des propositions finales, and médiation-arbitrage. -/

/-- The two methods section 4 names. -/
inductive ArbitrationMethod where
  | mediationFinalOfferSelection
  | mediationArbitration
  deriving DecidableEq, Repr

/-- Section 4: the method for one item, given whether the item is a
    monetary item. Subsection 4 (1) for monetary items, subsection
    4 (2) for the other items. -/
def methodForItem (monetary : Bool) : ArbitrationMethod :=
  if monetary then ArbitrationMethod.mediationFinalOfferSelection
  else ArbitrationMethod.mediationArbitration

/-- Section 4 run on the arbitrator's classification of one item. -/
def methodFor (i : DisputeItem) : ArbitrationMethod :=
  methodForItem i.arbitratorClassifiesMonetary

/-- Subsection 4 (1): a monetary item goes to mediation-final offer
    selection. -/
theorem monetary_item_final_offer_selection :
    methodForItem true = ArbitrationMethod.mediationFinalOfferSelection := rfl

/-- Subsection 4 (2): another item goes to mediation-arbitration. -/
theorem other_item_mediation_arbitration :
    methodForItem false = ArbitrationMethod.mediationArbitration := rfl

/-- The two methods are different methods: the classification changes
    the method. -/
theorem methods_differ : methodForItem true ≠ methodForItem false := by decide

/-- An item the arbitrator classifies as monetary takes the
    subsection 4 (1) method. -/
example : methodFor ⟨true⟩ = ArbitrationMethod.mediationFinalOfferSelection := rfl

/-- An item the arbitrator does not classify as monetary takes the
    subsection 4 (2) method. -/
example : methodFor ⟨false⟩ = ArbitrationMethod.mediationArbitration := rfl

/-! ## Section 5: timing of award

Subsection 5 (1): the arbitrator shall make an award with respect to
the monetary items in dispute within seven days after the first day
of the proceeding. Subsection 5 (2): subject to subsection (1), the
arbitrator shall make his or her award with respect to the remaining
items in dispute within 30 days after the first day of the
proceeding. The two deadlines are kept separate, as the text states
them; which deadline an item carries follows the subsection 3 (1)
classification. The French text agrees. -/

/-- Subsection 5 (1): the monetary award deadline, in days after the
    first day of the proceeding. -/
def monetaryAwardDeadlineDays : Nat := 7

/-- Subsection 5 (2): the remaining-items award deadline, in days
    after the first day of the proceeding. -/
def remainingAwardDeadlineDays : Nat := 30

/-- Section 5: an award `d` days after the first day meets its
    deadline exactly when `d` is within the deadline for its kind of
    item. -/
def awardComplies (monetary : Bool) (daysAfterFirstDay : Nat) : Prop :=
  daysAfterFirstDay ≤ if monetary then monetaryAwardDeadlineDays
                        else remainingAwardDeadlineDays

/-- Subsection 5 (1): the monetary award on day seven is in time. -/
theorem monetary_award_day_seven_in_time : awardComplies true 7 := by decide

/-- Subsection 5 (1), boundary: the monetary award on day eight is
    late, even though day eight is inside the other deadline. -/
theorem monetary_award_day_eight_late : ¬ awardComplies true 8 := by decide

/-- Subsection 5 (2): the remaining-items award on day 30 is in time. -/
theorem remaining_award_day_thirty_in_time : awardComplies false 30 := by decide

/-- Subsection 5 (2), boundary: the remaining-items award on day 31
    is late. -/
theorem remaining_award_day_thirtyone_late : ¬ awardComplies false 31 := by decide

/-- The same day eight that is late for a monetary item is in time
    for a remaining item. -/
example : awardComplies false 8 := by decide

/-! ## Subsection 6 (1): the parties prepare and execute the documents

Subsection 6 (1): within seven days after the arbitrator has made
both awards under section 5, the parties shall prepare and execute
documents giving effect to the award and those documents constitute
the new collective agreement. The French text agrees. -/

/-- Subsection 6 (1): the execution window, in days after both awards
    are made. -/
def executionDeadlineDays : Nat := 7

/-- Subsection 6 (1): executing `d` days after both awards meets the
    subsection's own window exactly when `d` is no more than seven.
    Subsection 6 (2) can extend the window; see below. -/
def partiesExecuteComplies (daysAfterBothAwards : Nat) : Prop :=
  daysAfterBothAwards ≤ executionDeadlineDays

/-- Subsection 6 (1): the documents the parties prepare and execute
    under the subsection constitute the new collective agreement. -/
def partiesDocumentsConstituteAgreement (preparedAndExecuted : Bool) : Prop :=
  preparedAndExecuted = true

/-- Boundary: execution on day seven is within the subsection 6 (1)
    window. -/
theorem execute_day_seven_complies : partiesExecuteComplies 7 := by decide

/-- Boundary: execution on day eight is outside the subsection 6 (1)
    window, so it needs the subsection 6 (2) extension. -/
theorem execute_day_eight_outside_window : ¬ partiesExecuteComplies 8 := by decide

/-- Documents prepared and executed under subsection 6 (1) constitute
    the new collective agreement. -/
theorem executed_documents_constitute_agreement :
    partiesDocumentsConstituteAgreement true := rfl

/-- Documents not prepared and executed do not take that effect under
    subsection 6 (1). -/
example : ¬ partiesDocumentsConstituteAgreement false := by
  intro h
  exact Bool.noConfusion h

/-! ## Subsection 6 (2): the extension, and its cap

Subsection 6 (2): the arbitrator may extend the period specified in
subsection (1) but the extended period shall end no later than 30
days after the arbitrator has made both awards. The French text
agrees. -/

/-- Subsection 6 (2): the last day an extended execution period can
    end, in days after both awards are made. -/
def maxExtendedDeadlineDays : Nat := 30

/-- Subsection 6 (2): an extended period ending `d` days after both
    awards respects the cap exactly when `d` is no more than 30. -/
def extensionComplies (extendedEndDay : Nat) : Prop :=
  extendedEndDay ≤ maxExtendedDeadlineDays

/-- Boundary: an extension ending on day 30 respects the cap. -/
theorem extension_to_day_thirty_complies : extensionComplies 30 := by decide

/-- Boundary: an extension ending on day 31 breaks the cap, however
    it is granted. -/
theorem extension_to_day_thirtyone_breaks_cap : ¬ extensionComplies 31 := by decide

/-- An extension to day 20 sits between the subsection 6 (1) window
    and the cap: outside the first, inside the second. -/
example : ¬ partiesExecuteComplies 20 ∧ extensionComplies 20 := by
  constructor <;> decide

/-! ## Subsection 6 (3): the arbitrator prepares the documents

Subsection 6 (3): if the parties do not prepare and execute the
documents as required under subsections (1) and (2), the arbitrator
shall prepare and give the necessary documents to the parties for
execution. The French text agrees. -/

/-- Who prepares the agreement documents. -/
inductive DocumentPreparer where
  | parties
  | arbitrator
  deriving DecidableEq, Repr

/-- Subsections 6 (1) to 6 (3): the parties prepare the documents when
    they prepare and execute them as required; when they do not, the
    arbitrator prepares them under subsection 6 (3). -/
def whoPrepares (partiesPreparedAndExecutedAsRequired : Bool) : DocumentPreparer :=
  if partiesPreparedAndExecutedAsRequired then DocumentPreparer.parties
  else DocumentPreparer.arbitrator

/-- When the parties do what subsections 6 (1) and 6 (2) require,
    they are the preparers. -/
theorem parties_prepare_when_they_comply :
    whoPrepares true = DocumentPreparer.parties := rfl

/-- When the parties do not, subsection 6 (3) makes the arbitrator
    the preparer. -/
theorem arbitrator_prepares_when_parties_do_not :
    whoPrepares false = DocumentPreparer.arbitrator := rfl

/-! ## Subsection 6 (4): failure to execute the arbitrator's documents

Subsection 6 (4): if either party fails to execute the documents
within seven days after the arbitrator gives them to the parties, the
documents come into force as though they had been executed by the
parties and those documents constitute the new collective agreement.
The French text agrees. -/

/-- The facts subsection 6 (4) turns on, once the arbitrator has
    given the documents to the parties under subsection 6 (3). -/
structure DeemedExecutionFacts where
  arbitratorGaveDocuments : Bool
  partyAExecutedWithinSeven : Bool
  partyBExecutedWithinSeven : Bool

/-- Subsection 6 (4): the documents come into force as though
    executed exactly when the arbitrator gave them to the parties and
    at least one party failed to execute within the seven days. -/
def documentsDeemedInForce (f : DeemedExecutionFacts) : Prop :=
  f.arbitratorGaveDocuments = true ∧
    (f.partyAExecutedWithinSeven = false ∨ f.partyBExecutedWithinSeven = false)

/-- Subsection 6 (4): documents in force under the subsection
    constitute the new collective agreement. -/
def deemedDocumentsConstituteAgreement (f : DeemedExecutionFacts) : Prop :=
  documentsDeemedInForce f

/-- One party's failure to execute within the seven days is enough:
    the documents come into force as though executed. -/
theorem deemed_in_force_when_one_party_fails (f : DeemedExecutionFacts) :
    f.arbitratorGaveDocuments = true → f.partyAExecutedWithinSeven = false →
    documentsDeemedInForce f :=
  fun hg ha => ⟨hg, Or.inl ha⟩

/-- The other party's failure works the same way. -/
theorem deemed_in_force_when_other_party_fails (f : DeemedExecutionFacts) :
    f.arbitratorGaveDocuments = true → f.partyBExecutedWithinSeven = false →
    documentsDeemedInForce f :=
  fun hg hb => ⟨hg, Or.inr hb⟩

/-- When both parties execute within the seven days, subsection 6 (4)
    does not deem the documents into force. -/
theorem not_deemed_when_both_execute (f : DeemedExecutionFacts) :
    f.partyAExecutedWithinSeven = true → f.partyBExecutedWithinSeven = true →
    ¬ documentsDeemedInForce f := by
  intro ha hb h
  cases h.2 with
  | inl hfa => rw [ha] at hfa; exact Bool.noConfusion hfa
  | inr hfb => rw [hb] at hfb; exact Bool.noConfusion hfb

/-- Documents the arbitrator never gave to the parties cannot come
    into force under subsection 6 (4). -/
theorem not_deemed_without_documents_given (f : DeemedExecutionFacts) :
    f.arbitratorGaveDocuments = false → ¬ documentsDeemedInForce f := by
  intro h hd
  rw [h] at hd
  exact Bool.noConfusion hd.1

/-- Documents in force under subsection 6 (4) constitute the new
    collective agreement, as the subsection states. -/
theorem deemed_documents_constitute_agreement (f : DeemedExecutionFacts) :
    documentsDeemedInForce f → deemedDocumentsConstituteAgreement f :=
  fun h => h

/-- The subsection 6 (4) case: documents given, one party executed in
    time, the other did not. -/
example : documentsDeemedInForce ⟨true, true, false⟩ := ⟨rfl, Or.inr rfl⟩

/-- Boundary: both parties executed within the seven days, so the
    deeming rule is not what puts the documents into force. -/
example : ¬ documentsDeemedInForce ⟨true, true, true⟩ := by
  intro h
  cases h.2 with
  | inl hfa => exact Bool.noConfusion hfa
  | inr hfb => exact Bool.noConfusion hfb

/-! ## Section 7

No rule is encoded for section 7. In the consolidation it is marked
"Omitted (revokes other Regulations)" in English and "Omis
(abrogation d'autres règlements)" in French; it carries no operative
text in either language. The revocation it records would have to be
read in the as-made version of the Regulation, outside this
consolidated scope. -/

end OnLaw.Reg050522Rules
