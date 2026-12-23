/-
  Ontario Regulation 552/06, APPEAL BODY FOR LOCAL LAND USE PLANNING
  MATTERS / ORGANISME D'APPEL POUR TRAITER DE QUESTIONS
  D'AMÉNAGEMENT DU TERRITOIRE À L'ÉCHELON LOCAL, under the City of
  Toronto Act, 2006. Rules layer for block on-regulation-060552.

  Pinned scope: docs/scope-review.json in this repository, revision
  560dff10283443a7f5847fc14bda3a6a9c0ccd5e, instrument
  regulation/060552, sections 1, 2, 3 and 4 in English and in French,
  status needs-reading. Structural evidence:
  Gen/en-regulations-04.lean and Gen/fr-regulations-03.lean (sections
  1 to 4 in each language; section 3 carries subsection (2); section 2
  refers to section 1).

  Source text fetched from e-Laws on Dec 23, 2026:
  English: https://www.ontario.ca/laws/api/v2/legislation/en/doc-search/regulation/060552
  JSON sha256 b2548fb6d12f21593788235db0316623007bb502438ec52fbf4e6c6ca34deabe.
  French: https://www.ontario.ca/laws/api/v2/legislation/fr/doc-search/reglement/060552
  JSON sha256 0b908b97d4840227b2ab1effb6f60882dc1ba75516c697d5cd38578d85b4130d.
  Consolidation period: from January 1, 2007. No amendments.
  Parent Act: City of Toronto Act, 2006, S.O. 2006, c. 11, Sched. A.
  The merged Text record for this block (Text PR #6, claim #1934)
  recorded the same two fingerprints from a Dec 22, 2026 fetch; the
  Dec 23, 2026 refetch matches them exactly, and the freshly fetched
  text agrees with the Text record on every section.

  What is modelled: section 1 (the appeal body shall establish rules
  of practice and procedure to govern its proceedings, and the rules
  shall deal with, at minimum, the matters listed in Schedule 1; the
  19 Schedule 1 matters are recorded below as data, and the "at
  minimum" test is encoded as a predicate over the matters a set of
  rules deals with), section 2 (the appeal body shall make the rules
  established under section 1 available to the public), and section 3
  (subsection (1): the appeal body shall produce an annual report on
  its operations, which shall include audited financial statements;
  subsection (2): the appeal body shall make the annual report
  available to the public).

  What is not modelled: section 4 carries no operative text in the
  consolidation in either language: it is omitted (provides for
  coming into force of provisions of this Regulation), so no rule is
  encoded for it, and the coming into force provision itself would
  have to be read in the as-made version, outside this consolidated
  scope. Schedule 1 is not a fifth section: the pinned structural
  record lists sections 1 to 4 only, with no separate schedule entry.
  Section 1 itself sends the reader to Schedule 1 for the minimum
  matters, so the schedule's matters enter this file only as the
  content of section 1's minimum, exactly as section 1 states them.
  The appeal body's composition, jurisdiction and appeal rights live
  in the City of Toronto Act, 2006, not in this Regulation, and the
  model decides nothing under the Act. The section 3 duty is annual;
  the model states it for one annual report, as the text states it.

  English and French agree in substance in every section and in
  Schedule 1: the same four sections, the same subsection 3 (2), the
  same 19 schedule matters in the same order, and the same omitted
  section 4. No divergence between the two versions was found, so
  there is nothing to note instead of modelling past it.
-/

namespace OnLaw.Reg060552Rules

/-- The pinned scope revision for on-regulation-060552, from docs/scope-review.json. -/
def scopeRevision : String :=
  "560dff10283443a7f5847fc14bda3a6a9c0ccd5e"

example : scopeRevision = "560dff10283443a7f5847fc14bda3a6a9c0ccd5e" := rfl

/-- SHA-256 of the English e-Laws JSON document fetched Dec 23, 2026. -/
def sourceHashEn : String :=
  "b2548fb6d12f21593788235db0316623007bb502438ec52fbf4e6c6ca34deabe"

/-- SHA-256 of the French e-Laws JSON document fetched Dec 23, 2026. -/
def sourceHashFr : String :=
  "0b908b97d4840227b2ab1effb6f60882dc1ba75516c697d5cd38578d85b4130d"

example : sourceHashEn = "b2548fb6d12f21593788235db0316623007bb502438ec52fbf4e6c6ca34deabe" := rfl
example : sourceHashFr = "0b908b97d4840227b2ab1effb6f60882dc1ba75516c697d5cd38578d85b4130d" := rfl

/-! ## Schedule 1: the matters section 1 names as the minimum

Section 1: the appeal body shall establish rules of practice and
procedure to govern its proceedings, which rules shall deal with, at
minimum, the matters listed in Schedule 1. Schedule 1 lists the 19
matters below, in this order. The French Schedule 1 (ANNEXE 1) lists
the same 19 matters in the same order. The `otherMatter` constructor
stands for any further matter a set of rules may also deal with:
section 1 sets a minimum, not a maximum, so dealing with more than
the 19 matters is permitted. -/

/-- One matter the rules of practice and procedure can deal with.
    The first 19 constructors are the matters listed in Schedule 1,
    in order; `otherMatter` is any matter beyond the Schedule. -/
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
def schedule1Matters : List ScheduleMatter :=
  [ScheduleMatter.applicationOfRules,
   ScheduleMatter.representativesAndNotice,
   ScheduleMatter.timingOfProceedings,
   ScheduleMatter.commencementOfProceedings,
   ScheduleMatter.notice,
   ScheduleMatter.documentsExhibitsFilingAndService,
   ScheduleMatter.discovery,
   ScheduleMatter.motionsAndForms,
   ScheduleMatter.settlementBeforeHearing,
   ScheduleMatter.summonsCompellingWitnessAttendance,
   ScheduleMatter.consolidatedHearings,
   ScheduleMatter.adjournments,
   ScheduleMatter.mediation,
   ScheduleMatter.preHearingConferences,
   ScheduleMatter.mannerOfHearings,
   ScheduleMatter.quorumAndPanels,
   ScheduleMatter.expiryOfMemberTermDuringHearing,
   ScheduleMatter.vacanciesOnAppealBody,
   ScheduleMatter.decisionsAndOrders]

/-- Schedule 1 lists exactly 19 matters. -/
example : schedule1Matters.length = 19 := rfl

/-- Mediation is one of the Schedule 1 matters (item 13). -/
example : ScheduleMatter.mediation ∈ schedule1Matters := by decide

/-- Decisions and orders is one of the Schedule 1 matters (item 19). -/
example : ScheduleMatter.decisionsAndOrders ∈ schedule1Matters := by decide

/-- A matter beyond the Schedule is not one of the 19 listed matters:
    section 1 does not require the rules to deal with it. -/
example : ScheduleMatter.otherMatter ∉ schedule1Matters := by decide

/-- Section 1, the minimum: a set of rules, described by the matters
    it deals with, deals with the section 1 minimum exactly when
    every Schedule 1 matter is among the matters it deals with. -/
def dealsWithMinimum (dealtWith : List ScheduleMatter) : Prop :=
  ∀ m, m ∈ schedule1Matters → m ∈ dealtWith

/-- Rules that deal with all 19 Schedule 1 matters meet the minimum. -/
theorem full_schedule_dealt_with : dealsWithMinimum schedule1Matters :=
  fun m hm => hm

/-- Rules that deal with the 19 matters and one more besides still
    meet the minimum: "at minimum" is a floor, not a ceiling. -/
example : dealsWithMinimum (ScheduleMatter.otherMatter :: schedule1Matters) := by
  decide

/-- Adding matters to a set of rules that meets the minimum keeps
    the minimum met. -/
theorem dealsWithMinimum_mono {l₁ l₂ : List ScheduleMatter} :
    dealsWithMinimum l₁ → (∀ m, m ∈ l₁ → m ∈ l₂) → dealsWithMinimum l₂ :=
  fun h hsub m hm => hsub m (h m hm)

/-- One Schedule 1 matter left out is enough to miss the minimum,
    however many of the others the rules deal with. -/
theorem missing_matter_breaks_minimum (dealtWith : List ScheduleMatter)
    (m : ScheduleMatter) :
    m ∈ schedule1Matters → m ∉ dealtWith → ¬ dealsWithMinimum dealtWith :=
  fun hm hnm hmin => hnm (hmin m hm)

/-- Boundary: rules that deal with no matters miss the minimum. -/
example : ¬ dealsWithMinimum [] :=
  missing_matter_breaks_minimum [] ScheduleMatter.mediation (by decide) (by decide)

/-- Boundary: rules that deal with only the first Schedule 1 matter
    still miss the minimum, because mediation (item 13) is left out. -/
example : ¬ dealsWithMinimum [ScheduleMatter.applicationOfRules] :=
  missing_matter_breaks_minimum _ ScheduleMatter.mediation (by decide) (by decide)

/-! ## The facts this model checks

One appeal body, one set of rules, one annual report. Section 1
turns on the rules being established and on the matters they deal
with; section 2 turns on the rules being available to the public;
section 3 turns on the annual report being produced, on its
including audited financial statements, and on its being available
to the public. -/

/-- The facts this model checks for one appeal body. -/
structure Facts where
  rulesEstablished : Bool
  mattersDealtWith : List ScheduleMatter
  rulesMadePublic : Bool
  annualReportProduced : Bool
  reportIncludesAuditedStatements : Bool
  annualReportMadePublic : Bool

/-! ## Section 1: establish rules that deal with the minimum

Section 1 states two duties: the appeal body shall establish rules
of practice and procedure to govern its proceedings, and those rules
shall deal with, at minimum, the Schedule 1 matters. Both halves must
hold. The French text agrees ("L'organisme d'appel établit des
règles de pratique et de procédure pour régir ses instances,
lesquelles règles traitent tout au moins des questions énumérées à
l'annexe 1"). -/

/-- Section 1: the appeal body has established rules of practice and
    procedure, and the rules deal with the Schedule 1 minimum. -/
def section1Complies (f : Facts) : Prop :=
  f.rulesEstablished = true ∧ dealsWithMinimum f.mattersDealtWith

/-- With no rules established, section 1 is not complied with,
    however complete the intended coverage: there are no rules to
    govern the proceedings. -/
theorem no_rules_no_section1 (f : Facts) :
    f.rulesEstablished = false → ¬ section1Complies f := by
  intro h hs
  unfold section1Complies at hs
  rw [h] at hs
  exact Bool.noConfusion hs.1

/-- Rules established, but leaving out a Schedule 1 matter, do not
    comply with section 1. -/
theorem missing_matter_no_section1 (f : Facts) (m : ScheduleMatter) :
    m ∈ schedule1Matters → m ∉ f.mattersDealtWith → ¬ section1Complies f :=
  fun hm hnm hs => missing_matter_breaks_minimum f.mattersDealtWith m hm hnm hs.2

/-- The section 1 case: rules established, dealing with all 19
    Schedule 1 matters. The other duties are irrelevant to section 1. -/
example : section1Complies ⟨true, schedule1Matters, false, false, false, false⟩ :=
  ⟨rfl, fun m hm => hm⟩

/-- Boundary: rules established but dealing with nothing fail
    section 1 on the minimum, not on the establishment. -/
example : ¬ section1Complies ⟨true, [], true, true, true, true⟩ :=
  missing_matter_no_section1 _ ScheduleMatter.mediation (by decide) (by decide)

/-- Boundary: full coverage on paper, but no rules established, fails
    section 1 on the establishment. -/
example : ¬ section1Complies ⟨false, schedule1Matters, true, true, true, true⟩ :=
  no_rules_no_section1 _ rfl

/-! ## Section 2: rules publicly available

Section 2: the appeal body shall make the rules established under
section 1 available to the public. The French text agrees. -/

/-- Section 2: the rules established under section 1 are available
    to the public. -/
def section2Complies (f : Facts) : Prop :=
  f.rulesMadePublic = true

/-- Rules that are not made available to the public do not comply
    with section 2. -/
theorem rules_not_public_no_section2 (f : Facts) :
    f.rulesMadePublic = false → ¬ section2Complies f := by
  intro h hs
  unfold section2Complies at hs
  rw [h] at hs
  exact Bool.noConfusion hs

/-- Rules made available to the public comply with section 2. -/
example : section2Complies ⟨true, schedule1Matters, true, false, false, false⟩ := rfl

/-- Boundary: established rules kept from the public fail section 2. -/
example : ¬ section2Complies ⟨true, schedule1Matters, false, true, true, true⟩ :=
  rules_not_public_no_section2 _ rfl

/-! ## Subsection 3 (1): the annual report, with audited statements

Subsection 3 (1): the appeal body shall produce an annual report on
its operations, which shall include audited financial statements.
The subsection states two duties: a report must be produced, and the
report must include audited financial statements. The French text
agrees ("prépare un rapport annuel de ses activités, lequel comprend
ses états financiers vérifiés"). -/

/-- Subsection 3 (1): an annual report on the appeal body's
    operations is produced, and it includes audited financial
    statements. -/
def section3_1Complies (f : Facts) : Prop :=
  f.annualReportProduced = true ∧ f.reportIncludesAuditedStatements = true

/-- With no annual report produced, subsection 3 (1) is not complied
    with. -/
theorem no_report_no_section3_1 (f : Facts) :
    f.annualReportProduced = false → ¬ section3_1Complies f := by
  intro h hs
  unfold section3_1Complies at hs
  rw [h] at hs
  exact Bool.noConfusion hs.1

/-- A report without audited financial statements does not comply
    with subsection 3 (1): the statements are part of what the
    subsection requires the report to include. -/
theorem unaudited_report_no_section3_1 (f : Facts) :
    f.reportIncludesAuditedStatements = false → ¬ section3_1Complies f := by
  intro h hs
  unfold section3_1Complies at hs
  rw [h] at hs
  exact Bool.noConfusion hs.2

/-- The subsection 3 (1) case: a report produced, with audited
    financial statements included. -/
example : section3_1Complies ⟨false, [], false, true, true, false⟩ := ⟨rfl, rfl⟩

/-- Boundary: a report produced without audited financial statements
    fails subsection 3 (1). -/
example : ¬ section3_1Complies ⟨true, schedule1Matters, true, true, false, true⟩ :=
  unaudited_report_no_section3_1 _ rfl

/-- Boundary: audited statements prepared but no annual report
    produced fails subsection 3 (1): the statements must be included
    in the report. -/
example : ¬ section3_1Complies ⟨true, schedule1Matters, true, false, true, true⟩ :=
  no_report_no_section3_1 _ rfl

/-! ## Subsection 3 (2): the annual report publicly available

Subsection 3 (2): the appeal body shall make the annual report
available to the public. The French text agrees. -/

/-- Subsection 3 (2): the annual report is available to the public. -/
def section3_2Complies (f : Facts) : Prop :=
  f.annualReportMadePublic = true

/-- An annual report that is not made available to the public does
    not comply with subsection 3 (2). -/
theorem report_not_public_no_section3_2 (f : Facts) :
    f.annualReportMadePublic = false → ¬ section3_2Complies f := by
  intro h hs
  unfold section3_2Complies at hs
  rw [h] at hs
  exact Bool.noConfusion hs

/-- An annual report made available to the public complies with
    subsection 3 (2). -/
example : section3_2Complies ⟨false, [], false, true, true, true⟩ := rfl

/-- Boundary: a complete report kept from the public fails
    subsection 3 (2). -/
example : ¬ section3_2Complies ⟨true, schedule1Matters, true, true, true, false⟩ :=
  report_not_public_no_section3_2 _ rfl

/-! ## The whole Regulation

Sections 1, 2, 3 (1) and 3 (2) together: each duty the Regulation
states must hold. Section 4 states no duty (see the note at the end
of this file). -/

/-- The appeal body complies with every operative duty in the
    Regulation: section 1, section 2, subsection 3 (1) and
    subsection 3 (2). -/
def complies (f : Facts) : Prop :=
  section1Complies f ∧ section2Complies f ∧
    section3_1Complies f ∧ section3_2Complies f

/-- The full case: rules established covering the Schedule 1 minimum
    and made public; an annual report produced with audited financial
    statements and made public. -/
example : complies ⟨true, schedule1Matters, true, true, true, true⟩ :=
  ⟨⟨rfl, fun m hm => hm⟩, rfl, ⟨rfl, rfl⟩, rfl⟩

/-- A section 1 failure is a failure of the whole Regulation. -/
theorem section1_failure_breaks_compliance (f : Facts) :
    ¬ section1Complies f → ¬ complies f :=
  fun h1 h => h1 h.1

/-- A section 2 failure is a failure of the whole Regulation. -/
theorem section2_failure_breaks_compliance (f : Facts) :
    ¬ section2Complies f → ¬ complies f :=
  fun h2 h => h2 h.2.1

/-- A subsection 3 (1) failure is a failure of the whole Regulation. -/
theorem section3_1_failure_breaks_compliance (f : Facts) :
    ¬ section3_1Complies f → ¬ complies f :=
  fun h3 h => h3 h.2.2.1

/-- A subsection 3 (2) failure is a failure of the whole Regulation. -/
theorem section3_2_failure_breaks_compliance (f : Facts) :
    ¬ section3_2Complies f → ¬ complies f :=
  fun h3 h => h3 h.2.2.2

/-- Boundary: everything done except the rules are not public. The
    Regulation is not complied with, on section 2 alone. -/
example : ¬ complies ⟨true, schedule1Matters, false, true, true, true⟩ :=
  section2_failure_breaks_compliance _ (rules_not_public_no_section2 _ rfl)

/-- Boundary: everything done except the report carries no audited
    financial statements. The Regulation is not complied with, on
    subsection 3 (1) alone. -/
example : ¬ complies ⟨true, schedule1Matters, true, true, false, true⟩ :=
  section3_1_failure_breaks_compliance _ (unaudited_report_no_section3_1 _ rfl)

/-- Boundary: everything done except one Schedule 1 matter (mediation)
    is left out of the rules. The Regulation is not complied with, on
    section 1 alone. -/
example : ¬ complies ⟨true, [ScheduleMatter.applicationOfRules], true, true, true, true⟩ :=
  section1_failure_breaks_compliance _
    (missing_matter_no_section1 _ ScheduleMatter.mediation (by decide) (by decide))

/-! ## Section 4

No rule is encoded for section 4. In the consolidation it is marked
"Omitted (provides for coming into force of provisions of this
Regulation)" in English and "Omis (prévoit l'entrée en vigueur des
dispositions du présent règlement)" in French; it carries no
operative text in either language. The coming into force provision
it records would have to be read in the as-made version of the
Regulation, outside this consolidated scope. -/

end OnLaw.Reg060552Rules
