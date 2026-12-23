# O. Reg. 552/06 appeal body decision checks

This limited decision model implements the duties stated in the [Rules layer](../../OnLaw/Reg060552Rules.lean) for O. Reg. 552/06. Use the [Text](text.md) edition (consolidation from January 1, 2007, no amendments) before evaluating inputs. The matters a set of rules deals with are an input to this model: it does not judge whether a rule in fact deals with a listed matter. Unknown facts stay unresolved upstream. This model does not determine the appeal body's composition, jurisdiction or appeal rights, which live in the City of Toronto Act, 2006.

- § 1. Check that rules of practice and procedure are established and that every Schedule 1 matter is among the matters they deal with. Dealing with further matters never breaks the minimum. One Schedule 1 matter left out fails the section, however many of the others are covered.
- § 2. Check that the rules established under § 1 are available to the public. Established rules kept from the public fail this section, even when § 1 passes.
- § 3(1). Check that an annual report on operations is produced and that it includes audited financial statements. Keep the two facts separate: a report without audited statements fails, and audited statements with no report fail, because the statements must be included in the report.
- § 3(2). Check that the annual report is available to the public. A complete report kept from the public fails this subsection only.
- Whole Regulation. The appeal body complies only when § 1, § 2, § 3(1) and § 3(2) all pass; any single failure is a failure of the whole. Section 4 states no duty: it is omitted in the consolidation (coming into force), and there is nothing to check.

```lean
namespace Reg060552

/-- One matter the rules of practice and procedure can deal with. The
    first 19 constructors are the matters listed in Schedule 1, in
    order; `otherMatter` is any matter beyond the Schedule. -/
inductive ScheduleMatter where
  | applicationOfRules
  | representativesAndNotice
  | timingOfProceedings
  | commencementOfProceedings
  | notice
  | documentsExhibitsFilingAndService
  | discovery
  | motionsAndForms
  | settlementBeforeHearing
  | summonsCompellingWitnessAttendance
  | consolidatedHearings
  | adjournments
  | mediation
  | preHearingConferences
  | mannerOfHearings
  | quorumAndPanels
  | expiryOfMemberTermDuringHearing
  | vacanciesOnAppealBody
  | decisionsAndOrders
  | otherMatter
  deriving DecidableEq, Repr

/-- Schedule 1: the 19 matters the rules shall deal with, at minimum,
    in the order the Schedule lists them. -/
def schedule1 : List ScheduleMatter :=
  [.applicationOfRules, .representativesAndNotice, .timingOfProceedings,
   .commencementOfProceedings, .notice, .documentsExhibitsFilingAndService,
   .discovery, .motionsAndForms, .settlementBeforeHearing,
   .summonsCompellingWitnessAttendance, .consolidatedHearings, .adjournments,
   .mediation, .preHearingConferences, .mannerOfHearings, .quorumAndPanels,
   .expiryOfMemberTermDuringHearing, .vacanciesOnAppealBody,
   .decisionsAndOrders]

/-- Section 1, the minimum: every Schedule 1 matter is among the
    matters the rules deal with. Extra matters never break the test. -/
def dealsWithMinimum (dealtWith : List ScheduleMatter) : Bool :=
  schedule1.all (fun m => decide (m ∈ dealtWith))

/-- Section 1: rules established, and dealing with the Schedule 1
    minimum. -/
def section1 (established : Bool) (dealtWith : List ScheduleMatter) : Bool :=
  established && dealsWithMinimum dealtWith

/-- Section 2: the rules established under section 1 are available to
    the public. -/
def section2 (rulesPublic : Bool) : Bool :=
  rulesPublic

/-- Subsection 3 (1): an annual report is produced, and it includes
    audited financial statements. -/
def section3_1 (reportProduced auditedIncluded : Bool) : Bool :=
  reportProduced && auditedIncluded

/-- Subsection 3 (2): the annual report is available to the public. -/
def section3_2 (reportPublic : Bool) : Bool :=
  reportPublic

/-- The whole Regulation: every operative duty holds. Section 4
    states no duty. -/
def complies (established : Bool) (dealtWith : List ScheduleMatter)
    (rulesPublic reportProduced auditedIncluded reportPublic : Bool) : Bool :=
  section1 established dealtWith && section2 rulesPublic &&
    section3_1 reportProduced auditedIncluded && section3_2 reportPublic

end Reg060552
```
