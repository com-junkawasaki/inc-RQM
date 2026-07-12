import IncRQM.Gauge.IntegerPhase

/-!
# Relative interference observations

An interference apparatus responds to the gauge-invariant relative holonomy,
not to either open-path phase separately.  `response` remains abstract here:
choosing the complex Born response requires an analytic `U(1)` development.

The observer index is physical bookkeeping in the RQM sense.  The theorems
below establish gauge invariance of the recorded value; they do not derive the
Born rule or identify all records belonging to different observers.
-/

namespace IncRQM

universe u v w

open scoped AbelianGaugeGroup

/-- A two-arm experiment whose observable is a response to relative phase. -/
structure InterferenceExperiment
    (V : Type u) (G : Type v) (Outcome : Type w)
    [AbelianGaugeGroup G] where
  source : V
  first : List V
  second : List V
  commonTarget : first.getLastD source = second.getLastD source
  response : G → Outcome

namespace InterferenceExperiment

/-- The outcome predicted from the relational comparison of the two arms. -/
def observe
    {V : Type u} {G : Type v} {Outcome : Type w}
    [AbelianGaugeGroup G]
    (experiment : InterferenceExperiment V G Outcome)
    (field : LinkField V G) : Outcome :=
  experiment.response
    (relativeHolonomy field experiment.source experiment.first experiment.second)

/-- Every relative-phase response is invariant under local gauge frames. -/
theorem observe_gauge_invariant
    {V : Type u} {G : Type v} {Outcome : Type w}
    [AbelianGaugeGroup G]
    (experiment : InterferenceExperiment V G Outcome)
    (frame : V → G) (field : LinkField V G) :
    experiment.observe (gaugeTransform frame field) = experiment.observe field := by
  unfold observe
  rw [relativeHolonomy_gauge_invariant frame field experiment.source
    experiment.first experiment.second experiment.commonTarget]

end InterferenceExperiment

/-- A fact established by interaction, explicitly relative to an observer. -/
structure RelativeRecord
    (System : Type u) (Observer : Type v) (Outcome : Type w) where
  system : System
  observer : Observer
  outcome : Outcome

/-- Store an experimental outcome as a fact relative to one physical system. -/
def recordRelative
    {V : Type u} {G : Type v} {Outcome : Type w} [AbelianGaugeGroup G]
    {System : Type u} {Observer : Type v}
    (system : System) (observer : Observer)
    (experiment : InterferenceExperiment V G Outcome)
    (field : LinkField V G) : RelativeRecord System Observer Outcome :=
  ⟨system, observer, experiment.observe field⟩

/-- Gauge changes do not alter the fact recorded relative to a fixed observer. -/
theorem recordRelative_gauge_invariant
    {V : Type u} {G : Type v} {Outcome : Type w} [AbelianGaugeGroup G]
    {System : Type u} {Observer : Type v}
    (system : System) (observer : Observer)
    (experiment : InterferenceExperiment V G Outcome)
    (frame : V → G) (field : LinkField V G) :
    recordRelative system observer experiment (gaugeTransform frame field) =
      recordRelative system observer experiment field := by
  unfold recordRelative
  rw [experiment.observe_gauge_invariant]

/-- The finite AB diagram as an interference experiment for any response. -/
def abExperiment
    {G : Type v} {Outcome : Type w} [AbelianGaugeGroup G]
    (response : G → Outcome) : InterferenceExperiment ABVertex G Outcome where
  source := .source
  first := ABVertex.upperPath
  second := ABVertex.lowerPath
  commonTarget := ABVertex.upper_lower_same_target
  response := response

/-- Concrete integer AB observations depend only on the signed arm difference. -/
theorem integerAB_observe
    {Outcome : Type w} (response : IntegerPhase → Outcome)
    (upperIn upperOut lowerIn lowerOut : Int) :
    (abExperiment response).observe
      (IntegerPhase.abField upperIn upperOut lowerIn lowerOut) =
    response ⟨lowerIn + lowerOut - upperIn - upperOut⟩ := by
  unfold InterferenceExperiment.observe abExperiment
  apply congrArg response
  generalize hphase : relativeHolonomy
    (IntegerPhase.abField upperIn upperOut lowerIn lowerOut)
    ABVertex.source ABVertex.upperPath ABVertex.lowerPath = phase
  cases phase with
  | mk angle =>
      have hangle := IntegerPhase.ab_relative_angle
        upperIn upperOut lowerIn lowerOut
      rw [hphase] at hangle
      change angle = lowerIn + lowerOut - upperIn - upperOut at hangle
      subst angle
      rfl

end IncRQM
