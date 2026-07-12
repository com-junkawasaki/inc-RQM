import IncRQM.Cell.Certified
import IncidenceTheory.Simplex

/-!
# Adapter from Inc incidence boundaries to physical boundary chains

This module uses the actual `IncidenceCore.Incidence` implementation from the
sibling `inc` repository.  Endpoint orientation and multiplicity are preserved
as signed integer coefficients; roles remain available in the source endpoint
but do not alter the abelian chain coefficient.
-/

namespace IncRQM

open IncidenceCore

universe u

/-- Signed multiplicity carried by an Inc endpoint. -/
def endpointCoefficient {I R : Type u} (endpoint : Endpoint I R) : Int :=
  match endpoint.sign with
  | Sign.neg => -(endpoint.mult : Int)
  | Sign.zero => 0
  | Sign.pos => endpoint.mult

@[simp] theorem endpointCoefficient_neg {I R : Type u}
    (i : I) (role : R) (mult : Nat) (positive : 1 ≤ mult) :
    endpointCoefficient
      ({ i := i, role := role, sign := Sign.neg, mult := mult,
         mult_pos := positive } : Endpoint I R) = -(mult : Int) := rfl

@[simp] theorem endpointCoefficient_zero {I R : Type u}
    (i : I) (role : R) (mult : Nat) (positive : 1 ≤ mult) :
    endpointCoefficient
      ({ i := i, role := role, sign := Sign.zero, mult := mult,
         mult_pos := positive } : Endpoint I R) = 0 := rfl

@[simp] theorem endpointCoefficient_pos {I R : Type u}
    (i : I) (role : R) (mult : Nat) (positive : 1 ≤ mult) :
    endpointCoefficient
      ({ i := i, role := role, sign := Sign.pos, mult := mult,
         mult_pos := positive } : Endpoint I R) = mult := rfl

/-- Inc boundary represented as a signed chain of incidence identifiers. -/
def incBoundaryChain {I R T : Type u} [DecidableEq I]
    (inc : Incidence I R T) (cell : I) : List (I × Int) :=
  (inc.boundary cell).map fun endpoint => (endpoint.i, endpointCoefficient endpoint)

/-- Coefficient of one incidence identifier in another incidence's boundary. -/
def incBoundaryCoefficient {I R T : Type u} [DecidableEq I]
    (inc : Incidence I R T) (cell edge : I) : Int :=
  (inc.boundary cell).foldl
    (fun total endpoint =>
      if endpoint.i = edge then total + endpointCoefficient endpoint else total) 0

/-- Real boundary matrix used by the quadratic lattice action. -/
def incBoundaryWeight {I R T : Type u} [DecidableEq I]
    (inc : Incidence I R T) (cell edge : I) : ℝ :=
  incBoundaryCoefficient inc cell edge

/-- The adapter preserves every endpoint's identity and signed multiplicity. -/
theorem incBoundaryChain_eq_map {I R T : Type u} [DecidableEq I]
    (inc : Incidence I R T) (cell : I) :
    incBoundaryChain inc cell =
      (inc.boundary cell).map fun endpoint =>
        (endpoint.i, endpointCoefficient endpoint) := rfl

namespace IncSimplexAdapter

open SimplexId

/-- The existing Inc face orientation is preserved exactly. -/
theorem face_chain :
    incBoundaryChain simplexIncidence face =
      [(e12, 1), (e02, -1), (e01, 1)] := by decide

theorem face_e12_weight :
    incBoundaryCoefficient simplexIncidence face e12 = 1 := by decide

theorem face_e02_weight :
    incBoundaryCoefficient simplexIncidence face e02 = -1 := by decide

theorem face_e01_weight :
    incBoundaryCoefficient simplexIncidence face e01 = 1 := by decide

theorem face_vertex_weight_zero :
    incBoundaryCoefficient simplexIncidence face v0 = 0 := by decide

/-- The adapter is used on an Inc model already certified by Inc's own `∂²` checker. -/
theorem source_inc_boundary_square_zero :
    verify_boundary_composition simplexIncidence simplexIdx = true :=
  simplexIncidence_boundary_square_zero

end IncSimplexAdapter
end IncRQM
