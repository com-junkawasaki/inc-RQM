import IncRQM.Cell.Complex

/-!
# Boundary square zero and integer-phase evaluation

An oriented edge has vertex boundary `target - source`.  Extending this over a
signed 2-cell boundary defines `∂₁(∂₂ cell)`.  Closed incidence boundaries are
recognized by the vanishing of every resulting vertex coefficient.
-/

namespace IncRQM

universe u v w

namespace CellComplex

/-- Contribution of one oriented edge to one vertex in `∂₁`. -/
def edgeVertexCoefficient
    {Vertex : Type u} {Edge : Type v} {Cell : Type w}
    [DecidableEq Vertex]
    (complex : CellComplex Vertex Edge Cell) (edge : Edge) (vertex : Vertex) : Int :=
  (if complex.edgeTarget edge = vertex then 1 else 0) -
    (if complex.edgeSource edge = vertex then 1 else 0)

/-- Coefficient of a vertex in `∂₁(∂₂ cell)`. -/
def boundaryBoundaryCoefficient
    {Vertex : Type u} {Edge : Type v} {Cell : Type w}
    [DecidableEq Vertex]
    (complex : CellComplex Vertex Edge Cell) (cell : Cell) (vertex : Vertex) : Int :=
  (complex.boundary cell).foldl
    (fun total occurrence =>
      total + occurrence.2 * complex.edgeVertexCoefficient occurrence.1 vertex) 0

/-- The chain-complex condition `∂₁ ∂₂ = 0`. -/
def BoundarySquareZero
    {Vertex : Type u} {Edge : Type v} {Cell : Type w}
    [DecidableEq Vertex]
    (complex : CellComplex Vertex Edge Cell) : Prop :=
  ∀ cell vertex, complex.boundaryBoundaryCoefficient cell vertex = 0

/-- Evaluate a signed cell boundary against integer-valued edge angles. -/
def boundaryAngle
    {Vertex : Type u} {Edge : Type v} {Cell : Type w}
    (complex : CellComplex Vertex Edge Cell)
    (edgeAngle : Edge → Int) (cell : Cell) : Int :=
  (complex.boundary cell).foldl
    (fun total occurrence => total + occurrence.2 * edgeAngle occurrence.1) 0

end CellComplex

namespace TwoSquareComplex

/-- Each local square is a closed chain: its boundary has no vertex boundary. -/
theorem boundary_square_zero : complex.BoundarySquareZero := by
  intro cell vertex
  cases cell <;> cases vertex <;> decide

theorem left_boundary_boundary_zero (vertex : Vertex) :
    complex.boundaryBoundaryCoefficient Cell.left vertex = 0 :=
  boundary_square_zero Cell.left vertex

theorem right_boundary_boundary_zero (vertex : Vertex) :
    complex.boundaryBoundaryCoefficient Cell.right vertex = 0 :=
  boundary_square_zero Cell.right vertex

/-- Concrete gauge-chain evaluation of the left cell. -/
theorem left_boundary_angle
    (angle : Edge → Int) :
    complex.boundaryAngle angle Cell.left =
      angle Edge.bottomLeft + angle Edge.shared -
        angle Edge.topLeft - angle Edge.leftSide := by
  simp [CellComplex.boundaryAngle, complex]
  omega

/-- Concrete gauge-chain evaluation of the right cell. -/
theorem right_boundary_angle
    (angle : Edge → Int) :
    complex.boundaryAngle angle Cell.right =
      angle Edge.bottomRight + angle Edge.rightSide -
        angle Edge.topRight - angle Edge.shared := by
  simp [CellComplex.boundaryAngle, complex]
  omega

/-- Adding local curvature angles removes the shared internal edge angle. -/
theorem glued_boundary_angle
    (angle : Edge → Int) :
    complex.boundaryAngle angle Cell.left +
      complex.boundaryAngle angle Cell.right =
      angle Edge.bottomLeft + angle Edge.bottomRight + angle Edge.rightSide -
        angle Edge.topRight - angle Edge.topLeft - angle Edge.leftSide := by
  rw [left_boundary_angle, right_boundary_angle]
  omega

/-- The glued angle is independent of the value assigned to the internal edge. -/
theorem glued_boundary_angle_internal_independent
    (first second : Edge → Int)
    (external : ∀ edge, edge ≠ Edge.shared → first edge = second edge) :
    complex.boundaryAngle first Cell.left + complex.boundaryAngle first Cell.right =
      complex.boundaryAngle second Cell.left + complex.boundaryAngle second Cell.right := by
  rw [glued_boundary_angle, glued_boundary_angle]
  rw [external Edge.bottomLeft (by decide), external Edge.bottomRight (by decide),
    external Edge.rightSide (by decide), external Edge.topRight (by decide),
    external Edge.topLeft (by decide), external Edge.leftSide (by decide)]

end TwoSquareComplex
end IncRQM
