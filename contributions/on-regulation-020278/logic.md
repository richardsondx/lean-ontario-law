# O. Reg. 278/02 construction financing decision checks

This limited decision model implements selected branches from the [Rules file](../../OnLaw/Reg020278Rules.lean). Use the [Text](text.md) edition. Clause 408 (4) (d) of the Municipal Act, 2001 is in the Act and outside this block; this model takes a by-law's character under that clause as an input. Unknown facts stay unresolved upstream. This model does not determine what the statement, the estimates or the report must say.

- § 1. Check whether the by-law is a debenture by-law under clause 408 (4) (d) and provides that instalments of principal or interest, or both, are not payable during the period of construction. Either deferral alone triggers the Regulation. A by-law outside the clause, or one deferring neither, is outside section 1.
- § 2(1). Check that council adopted the statement of policies and goals, and that the adoption came before the by-law was passed. A statement adopted only after the by-law fails. If no such by-law is passed, the step imposes nothing.
- § 2(2). Check that all five matters listed in clauses (a) to (e) were considered in preparing the statement. Leaving any one out leaves the step incomplete.
- § 3(1). Check the report count for the fiscal year. No report is due in a year with no clause 408 (4) (d) debentures outstanding. Otherwise at least one report is due, and at least the number council provided for when council provided for more frequent reports.
- § 3(2). Check that the report carries the five fixed contents in clauses (a) to (e). Clause (f) names no fixed item: further information is required only when council requires it or the treasurer is of the opinion it should be included.

```lean
namespace Reg020278

def triggers (under408_4_d defersPrincipal defersInterest : Bool) : Bool :=
  under408_4_d && (defersPrincipal || defersInterest)

def statementOk (passesBylaw adopted adoptedBefore : Bool) : Bool :=
  !passesBylaw || (adopted && adoptedBefore)

inductive Consideration
  | fixedAndEstimatedCosts
  | financingCheaperThanAlternatives
  | revenueEstimate
  | nonCompletionRisks
  | financialAndOtherRisks
  deriving DecidableEq, Repr

def requiredConsiderations : List Consideration :=
  [.fixedAndEstimatedCosts, .financingCheaperThanAlternatives,
   .revenueEstimate, .nonCompletionRisks, .financialAndOtherRisks]

def allConsidered (considered : List Consideration) : Bool :=
  requiredConsiderations.all fun c => considered.contains c

def minimumReports (hasOutstanding : Bool) (councilMinimum : Nat) : Nat :=
  if hasOutstanding then max 1 councilMinimum else 0

def reportCountOk (hasOutstanding : Bool) (councilMinimum presented : Nat) : Bool :=
  Nat.ble (minimumReports hasOutstanding councilMinimum) presented

inductive ReportContent
  | proportionAndChange
  | complianceStatement
  | updatedRevenueEstimate
  | repaymentDateRecord
  | yearlyInstalmentsStatement
  | otherInfo (label : String)
  deriving DecidableEq, Repr

def mandatoryContents : List ReportContent :=
  [.proportionAndChange, .complianceStatement, .updatedRevenueEstimate,
   .repaymentDateRecord, .yearlyInstalmentsStatement]

def contentsComplete (contents : List ReportContent) : Bool :=
  mandatoryContents.all fun c => contents.contains c

def clauseFRequired (councilRequires treasurerIncludes : Bool) : Bool :=
  councilRequires || treasurerIncludes

end Reg020278
```
