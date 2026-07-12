import IncRQM.Inc.Adapter

/-!
# Discrete Maxwell equation on an arbitrary finite Inc lattice

An `IncLattice` selects finite edge and plaquette incidence identifiers from an
actual `IncidenceCore.Incidence`.  The Inc endpoint signs and multiplicities
form its boundary matrix `B`.  For edge potential `A`, curvature is `B A`, the
quadratic Wilson/Maxwell action is `1/2 ‖B A‖²`, and variation at an edge is
`Bᵀ B A`.  The sourced discrete Maxwell equation is therefore `Bᵀ B A = J`.
-/

namespace IncRQM

open IncidenceCore
open scoped BigOperators

universe u v w

/-- Finite physical lattice selected from one Inc incidence carrier. -/
structure IncLattice
    (I R T : Type u) (Edge : Type v) (Cell : Type w)
    [DecidableEq I] [Fintype Edge] [DecidableEq Edge]
    [Fintype Cell] where
  inc : Incidence I R T
  edgeId : Edge → I
  cellId : Cell → I

namespace IncLattice

noncomputable section

variable {I R T : Type u} {Edge : Type v} {Cell : Type w}
  [DecidableEq I] [Fintype Edge] [DecidableEq Edge]
  [Fintype Cell]

/-- Boundary-matrix coefficient inherited from Inc. -/
def boundaryWeight (lattice : IncLattice I R T Edge Cell)
    (cell : Cell) (edge : Edge) : ℝ :=
  incBoundaryWeight lattice.inc (lattice.cellId cell) (lattice.edgeId edge)

/-- Discrete field strength `F = B A`. -/
def curvature (lattice : IncLattice I R T Edge Cell)
    (potential : Edge → ℝ) (cell : Cell) : ℝ :=
  ∑ edge, lattice.boundaryWeight cell edge * potential edge

/-- Quadratic abelian Wilson action (the Maxwell/small-angle Wilson action). -/
def maxwellAction (lattice : IncLattice I R T Edge Cell)
    (potential : Edge → ℝ) : ℝ :=
  (1 / 2 : ℝ) * ∑ cell, (lattice.curvature potential cell) ^ 2

/-- Coupling of an external conserved-current candidate to the edge potential. -/
def sourceCoupling (current potential : Edge → ℝ) : ℝ :=
  ∑ edge, current edge * potential edge

def sourcedAction (lattice : IncLattice I R T Edge Cell)
    (current potential : Edge → ℝ) : ℝ :=
  lattice.maxwellAction potential - sourceCoupling current potential

/-- `Bᵀ F`, the left side of the discrete Maxwell equation. -/
def maxwellResidual (lattice : IncLattice I R T Edge Cell)
    (potential : Edge → ℝ) (edge : Edge) : ℝ :=
  ∑ cell, lattice.boundaryWeight cell edge * lattice.curvature potential cell

/-- Sourced discrete Maxwell equation `Bᵀ B A = J`. -/
def SatisfiesMaxwell (lattice : IncLattice I R T Edge Cell)
    (current potential : Edge → ℝ) : Prop :=
  ∀ edge, lattice.maxwellResidual potential edge = current edge

/-- Change only one edge potential by `amount`. -/
def perturb (potential : Edge → ℝ) (selected : Edge) (amount : ℝ) : Edge → ℝ :=
  fun edge => potential edge + if edge = selected then amount else 0

theorem curvature_perturb (lattice : IncLattice I R T Edge Cell)
    (potential : Edge → ℝ) (selected : Edge) (amount : ℝ) (cell : Cell) :
    lattice.curvature (perturb potential selected amount) cell =
      lattice.curvature potential cell +
        amount * lattice.boundaryWeight cell selected := by
  classical
  unfold curvature perturb
  simp_rw [mul_add]
  rw [Finset.sum_add_distrib]
  simp [mul_comm]

/-- Sum of squared boundary weights controlling the quadratic remainder. -/
def edgeStiffness (lattice : IncLattice I R T Edge Cell) (edge : Edge) : ℝ :=
  ∑ cell, (lattice.boundaryWeight cell edge) ^ 2

/-- Exact variation formula, including its second-order remainder. -/
theorem maxwellAction_finite_difference
    (lattice : IncLattice I R T Edge Cell)
    (potential : Edge → ℝ) (selected : Edge) (amount : ℝ) :
    lattice.maxwellAction (perturb potential selected amount) -
      lattice.maxwellAction potential =
      amount * lattice.maxwellResidual potential selected +
        (amount ^ 2 / 2) * lattice.edgeStiffness selected := by
  classical
  unfold maxwellAction maxwellResidual edgeStiffness
  simp_rw [curvature_perturb]
  rw [← mul_sub, ← Finset.sum_sub_distrib]
  calc
    (1 / 2 : ℝ) *
        ∑ cell, ((lattice.curvature potential cell +
          amount * lattice.boundaryWeight cell selected) ^ 2 -
            lattice.curvature potential cell ^ 2) =
      ∑ cell, (amount *
          (lattice.boundaryWeight cell selected * lattice.curvature potential cell) +
        (amount ^ 2 / 2) * lattice.boundaryWeight cell selected ^ 2) := by
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro cell _
          ring
    _ = amount *
          ∑ cell, lattice.boundaryWeight cell selected * lattice.curvature potential cell +
        (amount ^ 2 / 2) * ∑ cell, lattice.boundaryWeight cell selected ^ 2 := by
          rw [Finset.sum_add_distrib, Finset.mul_sum, Finset.mul_sum]

/-- Exact sourced-action variation. -/
theorem sourcedAction_finite_difference
    (lattice : IncLattice I R T Edge Cell)
    (current potential : Edge → ℝ) (selected : Edge) (amount : ℝ) :
    lattice.sourcedAction current (perturb potential selected amount) -
      lattice.sourcedAction current potential =
      amount * (lattice.maxwellResidual potential selected - current selected) +
        (amount ^ 2 / 2) * lattice.edgeStiffness selected := by
  classical
  have hmax := lattice.maxwellAction_finite_difference potential selected amount
  have hmaxEq : lattice.maxwellAction (perturb potential selected amount) =
      lattice.maxwellAction potential +
        amount * lattice.maxwellResidual potential selected +
          (amount ^ 2 / 2) * lattice.edgeStiffness selected := by
    linarith
  unfold sourcedAction sourceCoupling
  have hsource :
      (∑ edge, current edge * perturb potential selected amount edge) =
        (∑ edge, current edge * potential edge) + current selected * amount := by
    unfold perturb
    simp_rw [mul_add]
    rw [Finset.sum_add_distrib]
    simp
  rw [hmaxEq, hsource]
  ring

/-- First variation coefficient of the sourced action. -/
def firstVariation (lattice : IncLattice I R T Edge Cell)
    (current potential : Edge → ℝ) (edge : Edge) : ℝ :=
  lattice.maxwellResidual potential edge - current edge

/-- Vanishing first variation is exactly the discrete Maxwell equation. -/
theorem stationary_iff_maxwell
    (lattice : IncLattice I R T Edge Cell)
    (current potential : Edge → ℝ) :
    (∀ edge, lattice.firstVariation current potential edge = 0) ↔
      lattice.SatisfiesMaxwell current potential := by
  unfold firstVariation SatisfiesMaxwell
  constructor <;> intro h edge
  · have := h edge
    linarith
  · have := h edge
    linarith

end

end IncLattice

namespace IncSimplexMaxwell

open IncidenceCore SimplexId

/-- Three oriented physical edges selected from Inc's checked simplex. -/
def edgeId : Fin 3 → SimplexId
  | ⟨0, _⟩ => e01
  | ⟨1, _⟩ => e02
  | ⟨2, _⟩ => e12

def lattice : IncLattice SimplexId SimplexRole GraphType (Fin 3) Unit where
  inc := simplexIncidence
  edgeId := edgeId
  cellId := fun _ => face

theorem curvature_formula (potential : Fin 3 → ℝ) :
    lattice.curvature potential () = potential 0 - potential 1 + potential 2 := by
  unfold IncLattice.curvature
  rw [Fin.sum_univ_three]
  simp [IncLattice.boundaryWeight, incBoundaryWeight,
    incBoundaryCoefficient, lattice, edgeId, simplexIncidence, simplexBoundary]
  ring

theorem residual_e01 (potential : Fin 3 → ℝ) :
    lattice.maxwellResidual potential 0 = lattice.curvature potential () := by
  simp [IncLattice.maxwellResidual, IncLattice.boundaryWeight,
    incBoundaryWeight, incBoundaryCoefficient, lattice, edgeId,
    simplexIncidence, simplexBoundary]

theorem residual_e02 (potential : Fin 3 → ℝ) :
    lattice.maxwellResidual potential 1 = -lattice.curvature potential () := by
  simp [IncLattice.maxwellResidual, IncLattice.boundaryWeight,
    incBoundaryWeight, incBoundaryCoefficient, lattice, edgeId,
    simplexIncidence, simplexBoundary]

theorem residual_e12 (potential : Fin 3 → ℝ) :
    lattice.maxwellResidual potential 2 = lattice.curvature potential () := by
  simp [IncLattice.maxwellResidual, IncLattice.boundaryWeight,
    incBoundaryWeight, incBoundaryCoefficient, lattice, edgeId,
    simplexIncidence, simplexBoundary]

/-- Vacuum stationarity on the single Inc face is equivalent to zero curvature. -/
theorem vacuum_maxwell_iff_zero_curvature (potential : Fin 3 → ℝ) :
    lattice.SatisfiesMaxwell (fun _ => 0) potential ↔
      lattice.curvature potential () = 0 := by
  constructor
  · intro h
    simpa [residual_e01] using h 0
  · intro h edge
    fin_cases edge
    · simp [residual_e01, h]
    · simp [residual_e02, h]
    · simp [residual_e12, h]

end IncSimplexMaxwell
end IncRQM
