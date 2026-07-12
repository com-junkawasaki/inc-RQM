import IncRQM.Physics.DiscreteMaxwell

/-!
# Edge refinement of finite Inc lattices

A refinement prolongs coarse edge potentials to fine edge potentials.  Its
load-bearing condition is the commuting diagram `B_f P = B_c`: curvature must
be independent of which resolution is used.  This module proves preservation
of the quadratic action and, with compatible sources, the sourced action and
all finite first-variation experiments.
-/

namespace IncRQM

open IncidenceCore
open scoped BigOperators

universe u v₁ v₂ w

namespace IncLattice

noncomputable section

variable {I R T : Type u} {CoarseEdge : Type v₁} {FineEdge : Type v₂}
  {Cell : Type w} [DecidableEq I]
  [Fintype CoarseEdge] [DecidableEq CoarseEdge]
  [Fintype FineEdge] [DecidableEq FineEdge]
  [Fintype Cell]

/-- Edge refinement whose prolongation commutes with the Inc boundary map. -/
structure EdgeRefinement
    (coarse : IncLattice I R T CoarseEdge Cell)
    (fine : IncLattice I R T FineEdge Cell) where
  prolong : (CoarseEdge → ℝ) → (FineEdge → ℝ)
  zero : prolong 0 = 0
  add : ∀ first second, prolong (first + second) = prolong first + prolong second
  smul : ∀ (scalar : ℝ) potential,
    prolong (scalar • potential) = scalar • prolong potential
  curvature_commutes : ∀ potential cell,
    fine.curvature (prolong potential) cell = coarse.curvature potential cell

namespace EdgeRefinement

variable {coarse : IncLattice I R T CoarseEdge Cell}
  {fine : IncLattice I R T FineEdge Cell}

/-- Quadratic Maxwell action is exactly resolution independent. -/
theorem maxwellAction_preserved
    (refinement : EdgeRefinement coarse fine)
    (potential : CoarseEdge → ℝ) :
    fine.maxwellAction (refinement.prolong potential) =
      coarse.maxwellAction potential := by
  unfold maxwellAction
  congr 1
  apply Finset.sum_congr rfl
  intro cell _
  rw [refinement.curvature_commutes]

/-- Prolongation preserves affine variations in every coarse direction. -/
theorem prolong_affine
    (refinement : EdgeRefinement coarse fine)
    (potential direction : CoarseEdge → ℝ) (amount : ℝ) :
    refinement.prolong (potential + amount • direction) =
      refinement.prolong potential + amount • refinement.prolong direction := by
  rw [refinement.add, refinement.smul]

/-- Fine and coarse currents couple identically to every prolonged potential. -/
def CompatibleSources
    (refinement : EdgeRefinement coarse fine)
    (coarseCurrent : CoarseEdge → ℝ) (fineCurrent : FineEdge → ℝ) : Prop :=
  ∀ potential, sourceCoupling fineCurrent (refinement.prolong potential) =
    sourceCoupling coarseCurrent potential

theorem sourcedAction_preserved
    (refinement : EdgeRefinement coarse fine)
    (coarseCurrent : CoarseEdge → ℝ) (fineCurrent : FineEdge → ℝ)
    (compatible : refinement.CompatibleSources coarseCurrent fineCurrent)
    (potential : CoarseEdge → ℝ) :
    fine.sourcedAction fineCurrent (refinement.prolong potential) =
      coarse.sourcedAction coarseCurrent potential := by
  unfold sourcedAction
  rw [refinement.maxwellAction_preserved, compatible]

/-- Every finite directional variation experiment agrees across refinement. -/
theorem sourced_finite_difference_preserved
    (refinement : EdgeRefinement coarse fine)
    (coarseCurrent : CoarseEdge → ℝ) (fineCurrent : FineEdge → ℝ)
    (compatible : refinement.CompatibleSources coarseCurrent fineCurrent)
    (potential direction : CoarseEdge → ℝ) (amount : ℝ) :
    fine.sourcedAction fineCurrent
        (refinement.prolong potential + amount • refinement.prolong direction) -
      fine.sourcedAction fineCurrent (refinement.prolong potential) =
    coarse.sourcedAction coarseCurrent (potential + amount • direction) -
      coarse.sourcedAction coarseCurrent potential := by
  rw [← refinement.prolong_affine]
  rw [refinement.sourcedAction_preserved coarseCurrent fineCurrent compatible,
    refinement.sourcedAction_preserved coarseCurrent fineCurrent compatible]

end EdgeRefinement
end
end IncLattice

namespace IncSimplexRefinement

open IncidenceCore SimplexId

/-- Each Inc simplex edge is represented by two fine edge slots. -/
def fineEdgeId : Fin 6 → SimplexId
  | ⟨0, _⟩ => e01
  | ⟨1, _⟩ => e02
  | ⟨2, _⟩ => e12
  | ⟨3, _⟩ => e01
  | ⟨4, _⟩ => e02
  | ⟨5, _⟩ => e12

def fineLattice : IncLattice SimplexId SimplexRole GraphType (Fin 6) Unit where
  inc := simplexIncidence
  edgeId := fineEdgeId
  cellId := fun _ => face

/-- Split every coarse edge potential equally between its two fine slots. -/
noncomputable def prolong (potential : Fin 3 → ℝ) : Fin 6 → ℝ
  | ⟨0, _⟩ => potential 0 / 2
  | ⟨1, _⟩ => potential 1 / 2
  | ⟨2, _⟩ => potential 2 / 2
  | ⟨3, _⟩ => potential 0 / 2
  | ⟨4, _⟩ => potential 1 / 2
  | ⟨5, _⟩ => potential 2 / 2

theorem fine_curvature_formula (potential : Fin 6 → ℝ) :
    fineLattice.curvature potential () =
      potential 0 - potential 1 + potential 2 +
        potential 3 - potential 4 + potential 5 := by
  unfold IncLattice.curvature
  rw [Fin.sum_univ_six]
  simp [IncLattice.boundaryWeight, incBoundaryWeight,
    incBoundaryCoefficient, fineLattice, fineEdgeId,
    simplexIncidence, simplexBoundary]
  ring

theorem curvature_commutes (potential : Fin 3 → ℝ) :
    fineLattice.curvature (prolong potential) () =
      IncSimplexMaxwell.lattice.curvature potential () := by
  rw [fine_curvature_formula, IncSimplexMaxwell.curvature_formula]
  simp [prolong]
  ring

noncomputable def refinement : IncLattice.EdgeRefinement
    IncSimplexMaxwell.lattice fineLattice where
  prolong := prolong
  zero := by funext edge; fin_cases edge <;> simp [prolong]
  add := by
    intro first second
    funext edge
    fin_cases edge <;> simp [prolong, Pi.add_apply] <;> ring
  smul := by
    intro scalar potential
    funext edge
    fin_cases edge <;> simp [prolong, Pi.smul_apply] <;> ring
  curvature_commutes := by
    intro potential cell
    cases cell
    exact curvature_commutes potential

theorem action_preserved (potential : Fin 3 → ℝ) :
    fineLattice.maxwellAction (refinement.prolong potential) =
      IncSimplexMaxwell.lattice.maxwellAction potential :=
  refinement.maxwellAction_preserved potential

/-- Split a coarse current equally between duplicate fine edge slots. -/
def splitCurrent (current : Fin 3 → ℝ) : Fin 6 → ℝ
  | ⟨0, _⟩ => current 0
  | ⟨1, _⟩ => current 1
  | ⟨2, _⟩ => current 2
  | ⟨3, _⟩ => current 0
  | ⟨4, _⟩ => current 1
  | ⟨5, _⟩ => current 2

theorem sources_compatible (current : Fin 3 → ℝ) :
    refinement.CompatibleSources current (splitCurrent current) := by
  intro potential
  unfold IncLattice.sourceCoupling
  rw [Fin.sum_univ_six, Fin.sum_univ_three]
  simp [refinement, prolong, splitCurrent]
  ring

theorem sourced_action_preserved (current potential : Fin 3 → ℝ) :
    fineLattice.sourcedAction (splitCurrent current)
        (refinement.prolong potential) =
      IncSimplexMaxwell.lattice.sourcedAction current potential :=
  refinement.sourcedAction_preserved current (splitCurrent current)
    (sources_compatible current) potential

end IncSimplexRefinement
end IncRQM
