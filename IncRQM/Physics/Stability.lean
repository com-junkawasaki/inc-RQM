import IncRQM.Physics.GlobalError
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Stability and residual-to-solution error

Consistency of the action is not enough for solution convergence: the
gauge-fixed Maxwell operator must also be stable.  This module bundles the
finite Inc operator `BᵀB` as a continuous linear map and proves the standard
coercive estimate `‖Aₕ-A*‖ ≤ ε/α` from a residual bound `ε`.
-/

namespace IncRQM

open IncidenceCore
open scoped BigOperators

universe u v w

namespace IncLattice

noncomputable section

variable {I R T : Type u} {Edge : Type v} {Cell : Type w}
  [DecidableEq I] [Fintype Edge] [DecidableEq Edge]
  [Fintype Cell]

theorem curvature_add (lattice : IncLattice I R T Edge Cell)
    (first second : Edge → ℝ) (cell : Cell) :
    lattice.curvature (first + second) cell =
      lattice.curvature first cell + lattice.curvature second cell := by
  unfold curvature
  simp_rw [Pi.add_apply, mul_add]
  exact Finset.sum_add_distrib

theorem curvature_smul (lattice : IncLattice I R T Edge Cell)
    (scalar : ℝ) (potential : Edge → ℝ) (cell : Cell) :
    lattice.curvature (scalar • potential) cell =
      scalar * lattice.curvature potential cell := by
  unfold curvature
  simp_rw [Pi.smul_apply, smul_eq_mul]
  calc
    (∑ edge, lattice.boundaryWeight cell edge * (scalar * potential edge)) =
        ∑ edge, scalar * (lattice.boundaryWeight cell edge * potential edge) := by
          apply Finset.sum_congr rfl
          intro edge _
          ring
    _ = scalar * ∑ edge, lattice.boundaryWeight cell edge * potential edge := by
      rw [Finset.mul_sum]

theorem maxwellResidual_add (lattice : IncLattice I R T Edge Cell)
    (first second : Edge → ℝ) :
    lattice.maxwellResidual (first + second) =
      lattice.maxwellResidual first + lattice.maxwellResidual second := by
  funext edge
  unfold maxwellResidual
  simp_rw [curvature_add, mul_add, Pi.add_apply]
  exact Finset.sum_add_distrib

theorem maxwellResidual_smul (lattice : IncLattice I R T Edge Cell)
    (scalar : ℝ) (potential : Edge → ℝ) :
    lattice.maxwellResidual (scalar • potential) =
      scalar • lattice.maxwellResidual potential := by
  funext edge
  unfold maxwellResidual
  simp_rw [curvature_smul, Pi.smul_apply, smul_eq_mul]
  calc
    (∑ cell, lattice.boundaryWeight cell edge *
        (scalar * lattice.curvature potential cell)) =
      ∑ cell, scalar * (lattice.boundaryWeight cell edge *
        lattice.curvature potential cell) := by
          apply Finset.sum_congr rfl
          intro cell _
          ring
    _ = scalar * ∑ cell, lattice.boundaryWeight cell edge *
        lattice.curvature potential cell := by
      rw [Finset.mul_sum]

/-- The actual finite Inc Maxwell operator `BᵀB` as a linear map. -/
def maxwellLinearMap (lattice : IncLattice I R T Edge Cell) :
    (Edge → ℝ) →ₗ[ℝ] (Edge → ℝ) where
  toFun := lattice.maxwellResidual
  map_add' := lattice.maxwellResidual_add
  map_smul' := lattice.maxwellResidual_smul

/-- Finite-dimensionality makes the Inc Maxwell operator continuous. -/
def maxwellContinuousLinearMap (lattice : IncLattice I R T Edge Cell) :
    (Edge → ℝ) →L[ℝ] (Edge → ℝ) :=
  LinearMap.toContinuousLinearMap lattice.maxwellLinearMap

@[simp] theorem maxwellContinuousLinearMap_apply
    (lattice : IncLattice I R T Edge Cell) (potential : Edge → ℝ) :
    lattice.maxwellContinuousLinearMap potential =
      lattice.maxwellResidual potential := rfl

end
end IncLattice

namespace Stability

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Coercivity/stability certificate after boundary conditions or gauge fixing. -/
structure Certificate (operator : E →L[ℝ] E) where
  alpha : ℝ
  alpha_pos : 0 < alpha
  lower : ∀ error, alpha * ‖error‖ ≤ ‖operator error‖

/-- A residual bound gives a quantitative solution-error bound. -/
theorem solution_error
    (operator : E →L[ℝ] E) (certificate : Certificate operator)
    (source exact approximate : E)
    (exact_solves : operator exact = source)
    {epsilon : ℝ}
    (residual_bound : ‖operator approximate - source‖ ≤ epsilon) :
    ‖approximate - exact‖ ≤ epsilon / certificate.alpha := by
  have hlower := certificate.lower (approximate - exact)
  rw [map_sub, exact_solves] at hlower
  apply (le_div_iff₀ certificate.alpha_pos).2
  nlinarith

/-- Applied directly to any finite Inc lattice with a stability certificate. -/
theorem inc_maxwell_solution_error
    {I R T : Type u} {Edge : Type v} {Cell : Type w}
    [DecidableEq I] [Fintype Edge] [DecidableEq Edge]
    [Fintype Cell]
    (lattice : IncLattice I R T Edge Cell)
    (certificate : Certificate lattice.maxwellContinuousLinearMap)
    (current exact approximate : Edge → ℝ)
    (exact_solves : lattice.maxwellResidual exact = current)
    {epsilon : ℝ}
    (residual_bound : ‖lattice.maxwellResidual approximate - current‖ ≤ epsilon) :
    ‖approximate - exact‖ ≤ epsilon / certificate.alpha :=
  solution_error lattice.maxwellContinuousLinearMap certificate current exact approximate
    exact_solves residual_bound

end Stability

namespace IncSimplexGaugeFixed

/-- Gauge-fixed one-coordinate slice of the Inc simplex potential space. -/
def potential (value : ℝ) : Fin 3 → ℝ
  | ⟨0, _⟩ => value
  | ⟨1, _⟩ => 0
  | ⟨2, _⟩ => 0

theorem curvature_eq (value : ℝ) :
    IncSimplexMaxwell.lattice.curvature (potential value) () = value := by
  rw [IncSimplexMaxwell.curvature_formula]
  simp [potential]

theorem residual_eq (value : ℝ) :
    IncSimplexMaxwell.lattice.maxwellResidual (potential value) =
      fun edge => match edge.1 with
        | 0 => value
        | 1 => -value
        | _ => value := by
  funext edge
  fin_cases edge
  · simp [IncSimplexMaxwell.residual_e01, curvature_eq]
  · simp [IncSimplexMaxwell.residual_e02, curvature_eq]
  · simp [IncSimplexMaxwell.residual_e12, curvature_eq]

/-- On the gauge-fixed physical curvature coordinate the operator is identity. -/
def reducedOperator : ℝ →L[ℝ] ℝ := ContinuousLinearMap.id ℝ ℝ

def reducedCertificate : Stability.Certificate reducedOperator where
  alpha := 1
  alpha_pos := by norm_num
  lower := by intro error; simp [reducedOperator]

theorem reduced_solution_error
    (source exact approximate epsilon : ℝ)
    (exact_solves : exact = source)
    (residual_bound : |approximate - source| ≤ epsilon) :
    |approximate - exact| ≤ epsilon := by
  have result := Stability.solution_error reducedOperator reducedCertificate
    source exact approximate (by simpa [reducedOperator] using exact_solves)
    (by simpa [Real.norm_eq_abs, reducedOperator] using residual_bound)
  simpa [Real.norm_eq_abs, reducedCertificate] using result

end IncSimplexGaugeFixed
end IncRQM
