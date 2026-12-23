/-
  Ontario Regulation 278/02, CONSTRUCTION FINANCING, under the
  Municipal Act, 2001. Rules layer for block on-regulation-020278.

  Pinned scope: docs/scope-review.json in this repository, revision
  560dff10283443a7f5847fc14bda3a6a9c0ccd5e, instrument
  regulation/020278, sections 1, 2, 3 and 4 in English and in French,
  status needs-reading. Structural evidence:
  Gen/en-regulations-02.lean and Gen/fr-regulations-01.lean.

  Source text fetched from e-Laws on Dec 23, 2026:
  English: https://www.ontario.ca/laws/api/v2/legislation/en/doc-search/regulation/020278
  JSON sha256 9a74ccb42e36e9a7c5f11d56d4f692678e585fea9305248ccb9161dffb3881cb.
  French: https://www.ontario.ca/laws/api/v2/legislation/fr/doc-search/reglement/020278
  JSON sha256 9cf6be7329f2b8e11bf34f03b56d44e4367c9e98cb9c45daa3d720547b4c679b.
  Consolidation period: from March 30, 2016. Legislative history: one
  amending regulation only, 76/16.
  Parent Act: Municipal Act, 2001, S.O. 2001, c. 25.

  What is modelled: section 1 (a municipality that passes a debenture
  by-law under clause 408 (4) (d) of the Act deferring instalments of
  principal or interest, or both, during construction shall do so only
  in accordance with this Regulation), subsection 2 (1) (council shall
  adopt a statement of policies and goals before passing such a
  by-law), subsection 2 (2) (the five matters council shall consider
  in preparing the statement), subsection 3 (1) (the treasurer's
  detailed report to council, once in each fiscal year in which such
  debentures are outstanding, or more frequently if council so
  provides), and subsection 3 (2) (the six contents of that report,
  clauses (a) to (e) fixed and clause (f) required when council
  requires it or the treasurer thinks it should be included).

  What is not modelled: clause 408 (4) (d) of the Act itself is in the
  Act and outside this block; the model takes a by-law's character
  under that clause as an input. Section 4 carries no operative text
  in the consolidation: it is omitted (it provided for the coming into
  force of provisions of this Regulation), so no rule is encoded for
  it, and the original coming into force provisions would have to be
  read in the as-made version. The contents of the estimates and
  statements (what the revenue estimate says, whether the debentures
  in fact complied) are judgments the Regulation assigns to council
  and the treasurer; the model encodes that the items are required,
  not what they must say.

  Order matters, as the Text record directs: the statement adopted
  under section 2 is the standard the treasurer reports against in
  clause 3 (2) (b), and clause 3 (2) (c) updates the revenue estimate
  first made under clause 2 (2) (c).

  English and French agree in substance in every section: the same
  four sections, the same clause 408 (4) (d) trigger, the same five
  considerations in subsection 2 (2) and the same six report contents
  in subsection 3 (2). No divergence between the two versions was
  found.
-/

namespace OnLaw.Reg020278Rules

/-- The pinned scope revision for on-regulation-020278, from docs/scope-review.json. -/
def scopeRevision : String :=
  "560dff10283443a7f5847fc14bda3a6a9c0ccd5e"

example : scopeRevision = "560dff10283443a7f5847fc14bda3a6a9c0ccd5e" := rfl

/-- SHA-256 of the English e-Laws JSON document fetched Dec 23, 2026. -/
def sourceHashEn : String :=
  "9a74ccb42e36e9a7c5f11d56d4f692678e585fea9305248ccb9161dffb3881cb"

/-- SHA-256 of the French e-Laws JSON document fetched Dec 23, 2026. -/
def sourceHashFr : String :=
  "9cf6be7329f2b8e11bf34f03b56d44e4367c9e98cb9c45daa3d720547b4c679b"

example : sourceHashEn = "9a74ccb42e36e9a7c5f11d56d4f692678e585fea9305248ccb9161dffb3881cb" := rfl
example : sourceHashFr = "9cf6be7329f2b8e11bf34f03b56d44e4367c9e98cb9c45daa3d720547b4c679b" := rfl

/-! ## Section 1: compliance with this Regulation

Section 1: a municipality that passes a debenture by-law under
clause 408 (4) (d) of the Act providing that instalments of principal
or interest, or both, are not payable during the period of
construction of an undertaking for which the debt was incurred shall
do so only in accordance with this Regulation. The French text
agrees. -/

/--
  The facts this model checks for one debenture by-law.

  `under408_4_d` records that the by-law is a debenture by-law under
  clause 408 (4) (d) of the Act. `defersPrincipal` and
  `defersInterest` record that the by-law provides that instalments
  of principal, or of interest, are not payable during the period of
  construction of the undertaking for which the debt was incurred.
-/
structure BylawFacts where
  under408_4_d : Bool
  defersPrincipal : Bool
  defersInterest : Bool

/-- Section 1: the by-laws the section speaks to are debenture
    by-laws under clause 408 (4) (d) that defer principal or interest,
    or both, during construction. -/
def section1Trigger (f : BylawFacts) : Prop :=
  f.under408_4_d = true ∧ (f.defersPrincipal = true ∨ f.defersInterest = true)

/-- Section 1: such a by-law may be passed only in accordance with
    this Regulation. -/
def mustFollowRegulation (f : BylawFacts) : Prop :=
  section1Trigger f

/-- A by-law under clause 408 (4) (d) deferring both principal and
    interest must be passed in accordance with this Regulation. -/
theorem trigger_must_follow (f : BylawFacts) :
    section1Trigger f → mustFollowRegulation f := fun h => h

/-- Deferring principal alone is enough: the section names principal
    or interest, or both. -/
theorem principal_only_triggers (f : BylawFacts) :
    f.under408_4_d = true → f.defersPrincipal = true → section1Trigger f :=
  fun h1 h2 => ⟨h1, Or.inl h2⟩

/-- Deferring interest alone is enough, for the same reason. -/
theorem interest_only_triggers (f : BylawFacts) :
    f.under408_4_d = true → f.defersInterest = true → section1Trigger f :=
  fun h1 h2 => ⟨h1, Or.inr h2⟩

/-- A clause 408 (4) (d) by-law that defers neither principal nor
    interest during construction is outside section 1: the section
    speaks only to by-laws providing that instalments are not payable
    during the period of construction. -/
theorem no_deferral_no_trigger (f : BylawFacts) :
    f.defersPrincipal = false → f.defersInterest = false → ¬ section1Trigger f := by
  intro hp hi h
  unfold section1Trigger at h
  cases h.2 with
  | inl hd => rw [hp] at hd; exact Bool.noConfusion hd
  | inr hd => rw [hi] at hd; exact Bool.noConfusion hd

/-- A by-law that is not a debenture by-law under clause 408 (4) (d)
    is outside section 1, however it treats instalments. -/
theorem not_408_4_d_no_trigger (f : BylawFacts) :
    f.under408_4_d = false → ¬ section1Trigger f := by
  intro h ht
  unfold section1Trigger at ht
  rw [h] at ht
  exact Bool.noConfusion ht.1

/-- Both principal and interest deferred under clause 408 (4) (d):
    section 1 applies. -/
example : section1Trigger ⟨true, true, true⟩ := ⟨rfl, Or.inl rfl⟩

/-- Principal deferred only: section 1 applies. -/
example : section1Trigger ⟨true, true, false⟩ := ⟨rfl, Or.inl rfl⟩

/-- Interest deferred only: section 1 applies. -/
example : section1Trigger ⟨true, false, true⟩ := ⟨rfl, Or.inr rfl⟩

/-- Nothing deferred during construction: section 1 does not apply. -/
example : ¬ section1Trigger ⟨true, false, false⟩ :=
  no_deferral_no_trigger _ rfl rfl

/-- A deferral by-law outside clause 408 (4) (d): section 1 does not apply. -/
example : ¬ section1Trigger ⟨false, true, true⟩ :=
  not_408_4_d_no_trigger _ rfl

/-! ## Subsection 2 (1): the statement of policies and goals

Subsection 2 (1): before a municipality passes a by-law under clause
408 (4) (d) of the Act, the council of the municipality shall adopt a
statement of policies and goals related to construction financing.
The French text agrees. -/

/--
  The facts this model checks for the statement step.

  `passesBylaw` records that the municipality passes a by-law under
  clause 408 (4) (d). `statementAdopted` records that council adopted
  a statement of policies and goals related to construction
  financing, and `adoptedBeforeBylaw` records that the adoption came
  before the by-law was passed, as subsection 2 (1) requires.
-/
structure StatementFacts where
  passesBylaw : Bool
  statementAdopted : Bool
  adoptedBeforeBylaw : Bool

/-- Subsection 2 (1): the step is satisfied when no such by-law is
    passed, or when the statement was adopted before the by-law. -/
def statementDutyMet (f : StatementFacts) : Prop :=
  f.passesBylaw = false ∨ (f.statementAdopted = true ∧ f.adoptedBeforeBylaw = true)

/-- A statement adopted before the by-law meets subsection 2 (1). -/
theorem adopted_before_meets (f : StatementFacts) :
    f.statementAdopted = true → f.adoptedBeforeBylaw = true → statementDutyMet f :=
  fun h1 h2 => Or.inr ⟨h1, h2⟩

/-- Passing the by-law with no statement adopted at all fails
    subsection 2 (1). -/
theorem no_statement_fails (f : StatementFacts) :
    f.passesBylaw = true → f.statementAdopted = false → ¬ statementDutyMet f := by
  intro hb hs h
  unfold statementDutyMet at h
  cases h with
  | inl hnb => rw [hb] at hnb; exact Bool.noConfusion hnb
  | inr hsa => rw [hs] at hsa; exact Bool.noConfusion hsa.1

/-- A statement adopted only after the by-law was passed fails
    subsection 2 (1): the adoption must come before. -/
theorem adopted_after_fails (f : StatementFacts) :
    f.passesBylaw = true → f.adoptedBeforeBylaw = false → ¬ statementDutyMet f := by
  intro hb ht h
  unfold statementDutyMet at h
  cases h with
  | inl hnb => rw [hb] at hnb; exact Bool.noConfusion hnb
  | inr hsa => rw [ht] at hsa; exact Bool.noConfusion hsa.2

/-- Statement adopted before the by-law: subsection 2 (1) is met. -/
example : statementDutyMet ⟨true, true, true⟩ := Or.inr ⟨rfl, rfl⟩

/-- By-law passed, no statement: subsection 2 (1) is not met. -/
example : ¬ statementDutyMet ⟨true, false, false⟩ :=
  no_statement_fails _ rfl rfl

/-- Statement adopted, but only after the by-law: not met. -/
example : ¬ statementDutyMet ⟨true, true, false⟩ :=
  adopted_after_fails _ rfl rfl

/-- No such by-law passed: subsection 2 (1) imposes nothing. -/
example : statementDutyMet ⟨false, false, false⟩ := Or.inl rfl

/-! ## Subsection 2 (2): what council shall consider

Subsection 2 (2): in preparing the statement under subsection (1),
the council of the municipality shall consider (a) the fixed and
estimated costs to the municipality; (b) whether the costs of the
proposed financing for the construction of the undertaking are lower
than other methods of financing available to the municipality; (c) a
detailed estimate with respect to the municipality's expectations of
revenue generation from the undertaking, once constructed; (d) the
risks to the municipality if the undertaking is not constructed or
completed within the period of construction as estimated by the
council; and (e) the financial and other risks for the municipality.
The French text agrees. -/

/-- The five matters subsection 2 (2) lists, clauses (a) to (e) in
    order. -/
inductive Consideration where
  | fixedAndEstimatedCosts
  | financingCheaperThanAlternatives
  | revenueEstimate
  | nonCompletionRisks
  | financialAndOtherRisks
  deriving DecidableEq, Repr

/-- Subsection 2 (2): the matters council shall consider in preparing
    the statement. -/
def requiredConsiderations : List Consideration :=
  [Consideration.fixedAndEstimatedCosts,
   Consideration.financingCheaperThanAlternatives,
   Consideration.revenueEstimate,
   Consideration.nonCompletionRisks,
   Consideration.financialAndOtherRisks]

/-- The subsection 2 (2) list has exactly the five clauses. -/
example : requiredConsiderations.length = 5 := rfl

/-- Subsection 2 (2): the consideration step is complete when every
    listed matter was considered. -/
def allConsidered (considered : List Consideration) : Prop :=
  ∀ c ∈ requiredConsiderations, c ∈ considered

/-- Clause (a), the fixed and estimated costs, must be considered. -/
theorem clause_a_required (considered : List Consideration) :
    allConsidered considered → Consideration.fixedAndEstimatedCosts ∈ considered :=
  fun h => h _ (by decide)

/-- Clause (b), whether the proposed financing costs less than other
    available methods, must be considered. -/
theorem clause_b_required (considered : List Consideration) :
    allConsidered considered → Consideration.financingCheaperThanAlternatives ∈ considered :=
  fun h => h _ (by decide)

/-- Clause (c), the detailed revenue estimate, must be considered.
    This is the estimate clause 3 (2) (c) later updates. -/
theorem clause_c_required (considered : List Consideration) :
    allConsidered considered → Consideration.revenueEstimate ∈ considered :=
  fun h => h _ (by decide)

/-- Clause (d), the risks if the undertaking is not constructed or
    not completed in the estimated period, must be considered. -/
theorem clause_d_required (considered : List Consideration) :
    allConsidered considered → Consideration.nonCompletionRisks ∈ considered :=
  fun h => h _ (by decide)

/-- Clause (e), the financial and other risks, must be considered. -/
theorem clause_e_required (considered : List Consideration) :
    allConsidered considered → Consideration.financialAndOtherRisks ∈ considered :=
  fun h => h _ (by decide)

/-- All five matters considered: subsection 2 (2) is complete. -/
example : allConsidered requiredConsiderations := by decide

/-- The order the matters were considered in does not matter. -/
example : allConsidered [Consideration.financialAndOtherRisks,
    Consideration.nonCompletionRisks, Consideration.revenueEstimate,
    Consideration.financingCheaperThanAlternatives,
    Consideration.fixedAndEstimatedCosts] := by decide

/-- Leaving out clause (e) leaves the consideration step incomplete,
    however many of the other matters were considered. -/
example : ¬ allConsidered [Consideration.fixedAndEstimatedCosts,
    Consideration.financingCheaperThanAlternatives,
    Consideration.revenueEstimate, Consideration.nonCompletionRisks] := by decide

/-- Considering nothing is not considering the five matters. -/
example : ¬ allConsidered [] := by decide

/-! ## Subsection 3 (1): the treasurer's yearly report

Subsection 3 (1): if a municipality has any outstanding debentures
under clause 408 (4) (d) of the Act in a fiscal year, the treasurer
of the municipality shall prepare and present to the municipal
council once in that fiscal year, or more frequently if the council
so provides, a detailed report on all of those debentures. The French
text agrees. -/

/--
  The facts this model checks for one fiscal year.

  `hasOutstanding` records that the municipality has outstanding
  debentures under clause 408 (4) (d) in that year.
  `councilMinimum` is the number of reports council has provided for
  in that year (0 when council has not provided for more frequent
  reports; the once-a-year floor in subsection 3 (1) applies on top
  of it). `reportsPresented` is the number of reports the treasurer
  prepared and presented to council in that year.
-/
structure ReportFacts where
  hasOutstanding : Bool
  councilMinimum : Nat
  reportsPresented : Nat

/-- Subsection 3 (1): the minimum number of reports due in the year.
    None when no such debentures are outstanding; otherwise at least
    one, and at least the number council provided for when council
    provided for more frequent reports. -/
def minimumReports (f : ReportFacts) : Nat :=
  match f.hasOutstanding with
  | false => 0
  | true => max 1 f.councilMinimum

/-- Subsection 3 (1): the reporting duty is met when at least the
    minimum number of reports was prepared and presented. -/
def reportDutyMet (f : ReportFacts) : Prop :=
  minimumReports f ≤ f.reportsPresented

/-- With debentures outstanding, at least one report is always due,
    whatever council provided. -/
theorem outstanding_needs_at_least_one (f : ReportFacts) :
    f.hasOutstanding = true → 1 ≤ minimumReports f := by
  intro h
  unfold minimumReports
  rw [h]
  exact Nat.le_max_left 1 f.councilMinimum

/-- With no debentures outstanding, subsection 3 (1) requires no
    report for that year. -/
theorem none_outstanding_none_due (f : ReportFacts) :
    f.hasOutstanding = false → minimumReports f = 0 := by
  intro h
  unfold minimumReports
  rw [h]

/-- When council provides for four reports, four is the minimum:
    two presented reports do not meet the duty. -/
theorem council_minimum_binds (f : ReportFacts) :
    f.hasOutstanding = true → f.councilMinimum = 4 → f.reportsPresented = 2 →
    ¬ reportDutyMet f := by
  intro ho hc hp hmet
  unfold reportDutyMet minimumReports at hmet
  rw [ho, hc, hp] at hmet
  exact (by decide : ¬ (max 1 4 ≤ 2)) hmet

/-- Outstanding debentures, one report, no council provision: the
    duty is met. -/
example : reportDutyMet ⟨true, 0, 1⟩ := by decide

/-- Outstanding debentures and no report at all: the duty is not met. -/
example : ¬ reportDutyMet ⟨true, 0, 0⟩ := by decide

/-- Council provided for quarterly reports and four were presented:
    the duty is met. -/
example : reportDutyMet ⟨true, 4, 4⟩ := by decide

/-- Council provided for quarterly reports and two were presented:
    the duty is not met, even though the once-a-year floor was passed. -/
example : ¬ reportDutyMet ⟨true, 4, 2⟩ := by decide

/-- No debentures outstanding and no report: nothing was due. -/
example : reportDutyMet ⟨false, 0, 0⟩ := by decide

/-! ## Subsection 3 (2): what the report shall contain

Subsection 3 (2): the report under subsection (1) shall contain
(a) a description of the estimated proportion of the total
debentures of the municipality issued under clause 408 (4) (d) of the
Act to the total long-term debt of the municipality and a description
of the change, if any, in that estimated proportion since the
previous year's report; (b) a statement by the treasurer as to
whether, in his or her opinion, all debentures issued under clause
408 (4) (d) of the Act were made in accordance with the statement of
policies and goals relating to construction financing adopted by the
municipality; (c) an update of the detailed estimate made under
clause 2 (2) (c) with respect to the municipality's expectations of
revenue generation from the undertaking; (d) a record of the date of
the repayment of each instalment of principal, interest or both
principal and interest made during the period of construction of the
undertaking for which the debentures were issued; (e) a statement of
the outstanding instalments of principal, interest or both principal
and interest repayable during the currency of the debentures that
will be due and payable in each year; and (f) such other information
that the council may require or that, in the opinion of the
treasurer, should be included. The French text agrees.

Clause (b) reports against the statement adopted under section 2,
and clause (c) updates the clause 2 (2) (c) estimate; the model keeps
those links in the item names and comments. -/

/-- One content item of the subsection 3 (2) report. The first five
    constructors are clauses (a) to (e), in order; `otherInfo` is
    clause (f), which carries whatever other information is in play,
    identified here by a label. -/
inductive ReportContent where
  | proportionAndChange
  | complianceStatement
  | updatedRevenueEstimate
  | repaymentDateRecord
  | yearlyInstalmentsStatement
  | otherInfo (label : String)
  deriving DecidableEq, Repr

/-- Subsection 3 (2): the contents every report must carry, clauses
    (a) to (e). Clause (f) is conditional; see `clauseFRequired`. -/
def mandatoryContents : List ReportContent :=
  [ReportContent.proportionAndChange,
   ReportContent.complianceStatement,
   ReportContent.updatedRevenueEstimate,
   ReportContent.repaymentDateRecord,
   ReportContent.yearlyInstalmentsStatement]

/-- The fixed part of the subsection 3 (2) list has exactly five
    items. -/
example : mandatoryContents.length = 5 := rfl

/-- Subsection 3 (2): a report's contents are complete when every
    clause (a) to (e) item is in it. -/
def contentsComplete (contents : List ReportContent) : Prop :=
  ∀ c ∈ mandatoryContents, c ∈ contents

/-- Clause (a), the estimated proportion and its change since the
    previous year's report, must be in the report. -/
theorem clause_3_2_a_required (contents : List ReportContent) :
    contentsComplete contents → ReportContent.proportionAndChange ∈ contents :=
  fun h => h _ (by decide)

/-- Clause (b), the treasurer's statement on compliance with the
    adopted statement of policies and goals, must be in the report. -/
theorem clause_3_2_b_required (contents : List ReportContent) :
    contentsComplete contents → ReportContent.complianceStatement ∈ contents :=
  fun h => h _ (by decide)

/-- Clause (c), the update of the clause 2 (2) (c) revenue estimate,
    must be in the report. -/
theorem clause_3_2_c_required (contents : List ReportContent) :
    contentsComplete contents → ReportContent.updatedRevenueEstimate ∈ contents :=
  fun h => h _ (by decide)

/-- Clause (d), the record of repayment dates during construction,
    must be in the report. -/
theorem clause_3_2_d_required (contents : List ReportContent) :
    contentsComplete contents → ReportContent.repaymentDateRecord ∈ contents :=
  fun h => h _ (by decide)

/-- Clause (e), the statement of outstanding instalments due in each
    year, must be in the report. -/
theorem clause_3_2_e_required (contents : List ReportContent) :
    contentsComplete contents → ReportContent.yearlyInstalmentsStatement ∈ contents :=
  fun h => h _ (by decide)

/-- All five fixed items present: the contents are complete. -/
example : contentsComplete mandatoryContents := by decide

/-- Extra clause (f) information does not disturb completeness. -/
example : contentsComplete (mandatoryContents ++
    [ReportContent.otherInfo "auditor's letter"]) := by decide

/-- Leaving out clause (b), the compliance statement, leaves the
    contents incomplete, with the other four items present. -/
example : ¬ contentsComplete [ReportContent.proportionAndChange,
    ReportContent.updatedRevenueEstimate, ReportContent.repaymentDateRecord,
    ReportContent.yearlyInstalmentsStatement] := by decide

/-- Clause (f) information alone is none of the fixed contents. -/
example : ¬ contentsComplete [ReportContent.otherInfo "auditor's letter"] := by decide

/-- Subsection 3 (2), clause (f): other information is required
    exactly when council requires it or the treasurer is of the
    opinion it should be included. Unlike clauses (a) to (e), clause
    (f) names no fixed item; it is recorded here as the condition
    under which further information becomes required. -/
def clauseFRequired (councilRequires : Bool) (treasurerIncludes : Bool) : Prop :=
  councilRequires = true ∨ treasurerIncludes = true

/-- When council requires other information, clause (f) requires it. -/
theorem clause_f_when_council_requires :
    clauseFRequired true false := Or.inl rfl

/-- When the treasurer thinks other information should be included,
    clause (f) requires it, whether or not council required it. -/
theorem clause_f_when_treasurer_includes :
    clauseFRequired false true := Or.inr rfl

/-- When neither council requires it nor the treasurer thinks it
    should be included, clause (f) requires nothing further. -/
theorem clause_f_not_required_otherwise :
    ¬ clauseFRequired false false := by
  intro h
  cases h with
  | inl hc => exact Bool.noConfusion hc
  | inr ht => exact Bool.noConfusion ht

/-! ## Section 4

No rules are encoded for section 4. In the consolidation it is
omitted: it provided for the coming into force of provisions of this
Regulation, and carries no operative text in either language. The
French text is the same ("Omis"). The original coming into force
provisions would have to be read in the as-made version of the
Regulation, outside this consolidated scope. -/

end OnLaw.Reg020278Rules
