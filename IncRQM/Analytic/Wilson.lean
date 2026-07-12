import IncRQM.Analytic.U1

/-!
# Wilson action and a discrete field equation

For analytic U(1), the local Wilson density is `1 - Re(Uₚ)`.  Its finite sum is
gauge invariant.  A real quadratic small-angle model is also included to make
the shared-link Euler–Lagrange equation explicit and checkable.
-/

namespace IncRQM

noncomputable section

open scoped AbelianGaugeGroup BigOperators

namespace AnalyticU1

/-- Standard U(1) Wilson plaquette density. -/
def wilsonDensity (curvature : Circle) : ℝ :=
  1 - (curvature : ℂ).re

theorem wilsonDensity_nonneg (curvature : Circle) :
    0 ≤ wilsonDensity curvature := by
  unfold wilsonDensity
  have hre : (curvature : ℂ).re ≤ ‖(curvature : ℂ)‖ := Complex.re_le_norm _
  rw [Circle.norm_coe] at hre
  linarith

/-- Finite Wilson action on an explicit list of plaquettes. -/
def wilsonAction
    {V : Type*} (plaquettes : List (Plaquette V))
    (field : LinkField V Circle) : ℝ :=
  (plaquettes.map fun p => wilsonDensity (p.curvature field)).sum

theorem wilsonAction_gauge_invariant
    {V : Type*} (plaquettes : List (Plaquette V))
    (frame : V → Circle) (field : LinkField V Circle) :
    wilsonAction plaquettes (gaugeTransform frame field) =
      wilsonAction plaquettes field := by
  unfold wilsonAction
  change (Plaquette.actionTerms wilsonDensity plaquettes
      (gaugeTransform frame field)).sum =
    (Plaquette.actionTerms wilsonDensity plaquettes field).sum
  rw [Plaquette.actionTerms_gauge_invariant wilsonDensity plaquettes frame field]

theorem wilsonAction_nonneg
    {V : Type*} (plaquettes : List (Plaquette V))
    (field : LinkField V Circle) : 0 ≤ wilsonAction plaquettes field := by
  unfold wilsonAction
  apply List.sum_nonneg
  intro value hvalue
  simp only [List.mem_map] at hvalue
  obtain ⟨plaquette, _, rfl⟩ := hvalue
  exact wilsonDensity_nonneg _

/-- Quadratic small-angle action for two cells sharing one oriented link. -/
def quadraticTwoCellAction (leftOuter shared rightOuter : ℝ) : ℝ :=
  (leftOuter + shared) ^ 2 + (rightOuter - shared) ^ 2

/-- Algebraic derivative of the quadratic action with respect to the shared link. -/
def quadraticSharedDerivative (leftOuter shared rightOuter : ℝ) : ℝ :=
  2 * (leftOuter + shared) - 2 * (rightOuter - shared)

/-- The discrete Euler–Lagrange equation equates adjacent oriented curvatures. -/
theorem quadratic_euler_lagrange_iff
    (leftOuter shared rightOuter : ℝ) :
    quadraticSharedDerivative leftOuter shared rightOuter = 0 ↔
      leftOuter + shared = rightOuter - shared := by
  unfold quadraticSharedDerivative
  constructor <;> intro h <;> linarith

/-- The unique stationary shared-link value is half the outer imbalance. -/
theorem quadratic_stationary_iff
    (leftOuter shared rightOuter : ℝ) :
    quadraticSharedDerivative leftOuter shared rightOuter = 0 ↔
      shared = (rightOuter - leftOuter) / 2 := by
  unfold quadraticSharedDerivative
  constructor <;> intro h <;> linarith

/-- Exact finite-difference check that the declared derivative is the quadratic slope. -/
theorem quadratic_finite_difference
    (leftOuter shared rightOuter δ : ℝ) :
    quadraticTwoCellAction leftOuter (shared + δ) rightOuter -
      quadraticTwoCellAction leftOuter shared rightOuter =
      δ * quadraticSharedDerivative leftOuter shared rightOuter + 2 * δ ^ 2 := by
  unfold quadraticTwoCellAction quadraticSharedDerivative
  ring

end AnalyticU1
end
end IncRQM
