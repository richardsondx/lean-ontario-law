namespace OnLaw.Rules

structure Source where
  instrument : String
  context : String
  sectionId : String
  evidenceHash : String

structure Rule (Facts : Type) where
  source : Source
  applies : Facts → Prop
  exception : Facts → Prop
  outcome : Facts → Prop

def Rule.holds {Facts : Type} (r : Rule Facts) (x : Facts) : Prop :=
  r.applies x ∧ ¬ r.exception x → r.outcome x

def pilot : Source := ⟨"ESA", "body", "20(2)", "205f331daf697e361a8bcd09dbf59e11d9d78e607534f48c39afea5ed48e3075"⟩
example : pilot.sectionId = "20(2)" := rfl
end OnLaw.Rules
