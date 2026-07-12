import IncRQM.Cell.Holonomy
import Mathlib.Analysis.Complex.Circle

/-!
# Analytic U(1) phases and Born interference

This module instantiates the algebraic gauge core with Mathlib's unit circle in
`ℂ`.  The equal-arm two-path response is the squared complex norm of `1 + U`,
where `U` is relative holonomy.  Thus it is a genuine Born intensity, not an
uninterpreted response function.
-/

namespace IncRQM

noncomputable section

/-- Mathlib's analytic unit circle satisfies the exact gauge-group interface. -/
instance circleAbelianGaugeGroup : AbelianGaugeGroup Circle where
  one := 1
  mul := (· * ·)
  inv := Inv.inv
  mul_assoc := mul_assoc
  mul_comm := mul_comm
  one_mul := one_mul
  inv_mul := inv_mul_cancel
  inv_mul_distrib := by intro a b; simp [mul_comm]
  inv_inv := inv_inv

open scoped AbelianGaugeGroup

namespace AnalyticU1

/-- The analytic phase `exp(iθ)` on the unit circle. -/
def phase (θ : ℝ) : Circle := Circle.exp θ

@[simp] theorem phase_zero : phase 0 = 1 := by
  exact map_zero Circle.expHom

theorem phase_add (θ φ : ℝ) : phase (θ + φ) = phase θ * phase φ := by
  exact map_add Circle.expHom θ φ

theorem phase_neg (θ : ℝ) : phase (-θ) = (phase θ)⁻¹ := by
  exact map_neg Circle.expHom θ

/-- Map the discrete integer-angle model into analytic U(1) at spacing `step`. -/
def liftInteger (step : ℝ) (p : IntegerPhase) : Circle :=
  phase (p.angle * step)

theorem liftInteger_one (step : ℝ) : liftInteger step 1 = 1 := by
  simp [liftInteger, phase]

theorem liftInteger_mul (step : ℝ) (a b : IntegerPhase) :
    liftInteger step (a * b) = liftInteger step a * liftInteger step b := by
  simp only [liftInteger, IntegerPhase.mul_angle]
  rw [show ((a.angle + b.angle : Int) : ℝ) * step =
      a.angle * step + b.angle * step by push_cast; ring]
  exact phase_add _ _

theorem liftInteger_inv (step : ℝ) (a : IntegerPhase) :
    liftInteger step a⁻¹ = (liftInteger step a)⁻¹ := by
  simp only [liftInteger, IntegerPhase.inv_angle]
  rw [show ((-a.angle : Int) : ℝ) * step = -(a.angle * step) by push_cast; ring]
  exact phase_neg _

/-- Equal-arm complex amplitude after factoring out the first path phase. -/
def equalArmAmplitude (relative : Circle) : ℂ := 1 + (relative : ℂ)

/-- Born intensity for the equal-arm two-path experiment. -/
def bornResponse (relative : Circle) : ℝ :=
  Complex.normSq (equalArmAmplitude relative)

/-- Standard interference-fringe formula `2 + 2 cos(Δφ)` in circle coordinates. -/
theorem bornResponse_eq (relative : Circle) :
    bornResponse relative = 2 + 2 * (relative : ℂ).re := by
  simp [bornResponse, equalArmAmplitude, Complex.normSq_add,
    Circle.normSq_coe]
  ring

theorem bornResponse_nonneg (relative : Circle) : 0 ≤ bornResponse relative :=
  Complex.normSq_nonneg _

/-- The analytic AB experiment with a genuine complex Born response. -/
def abBornExperiment : InterferenceExperiment ABVertex Circle ℝ :=
  abExperiment bornResponse

/-- Born intensity is invariant under every local U(1) gauge transformation. -/
theorem abBorn_gauge_invariant
    (frame : ABVertex → Circle) (field : LinkField ABVertex Circle) :
    abBornExperiment.observe (gaugeTransform frame field) =
      abBornExperiment.observe field :=
  abBornExperiment.observe_gauge_invariant frame field

/-- The discrete AB phase feeds the analytic Born response through `exp(iθ)`. -/
def integerABBornResponse (step : ℝ)
    (upperIn upperOut lowerIn lowerOut : Int) : ℝ :=
  bornResponse (phase
    ((lowerIn + lowerOut - upperIn - upperOut : Int) * step))

theorem integerABBornResponse_eq (step : ℝ)
    (upperIn upperOut lowerIn lowerOut : Int) :
    integerABBornResponse step upperIn upperOut lowerIn lowerOut =
      2 + 2 * ((phase
        ((lowerIn + lowerOut - upperIn - upperOut : Int) * step) : Circle) : ℂ).re :=
  bornResponse_eq _

end AnalyticU1
end
end IncRQM
