import IncRQM.Gauge.Gluing

/-!
# Explicit finite incidence-cell complexes

This is the first combinatorial cell layer in the Inc–RQM project.  A complex
has incidence endpoints for edges and signed edge occurrences in each 2-cell
boundary.  Gluing is addition of boundary chains; an internal edge disappears
when its two occurrences have opposite signs.
-/

namespace IncRQM

universe u v w

/-- A finite-style 2-dimensional incidence presentation. -/
structure CellComplex (Vertex : Type u) (Edge : Type v) (Cell : Type w) where
  edgeSource : Edge → Vertex
  edgeTarget : Edge → Vertex
  boundary : Cell → List (Edge × Int)

namespace CellComplex

/-- Signed multiplicity of one edge in a boundary chain. -/
def coefficient
    {Vertex : Type u} {Edge : Type v} {Cell : Type w} [DecidableEq Edge]
    (complex : CellComplex Vertex Edge Cell) (cell : Cell) (edge : Edge) : Int :=
  (complex.boundary cell).foldl
    (fun total occurrence =>
      if occurrence.1 = edge then total + occurrence.2 else total) 0

/-- Coefficient after gluing two cells by addition of their boundary chains. -/
def gluedCoefficient
    {Vertex : Type u} {Edge : Type v} {Cell : Type w} [DecidableEq Edge]
    (complex : CellComplex Vertex Edge Cell)
    (first second : Cell) (edge : Edge) : Int :=
  complex.coefficient first edge + complex.coefficient second edge

/-- Boundary-chain gluing is pointwise addition of signed multiplicities. -/
theorem gluedCoefficient_eq_add
    {Vertex : Type u} {Edge : Type v} {Cell : Type w} [DecidableEq Edge]
    (complex : CellComplex Vertex Edge Cell)
    (first second : Cell) (edge : Edge) :
    complex.gluedCoefficient first second edge =
      complex.coefficient first edge + complex.coefficient second edge := rfl

end CellComplex

namespace TwoSquareComplex

inductive Vertex where
  | bottomLeft | bottomMiddle | bottomRight
  | topLeft | topMiddle | topRight
  deriving DecidableEq, Repr

inductive Edge where
  | bottomLeft | bottomRight
  | leftSide | shared | rightSide
  | topLeft | topRight
  deriving DecidableEq, Repr

inductive Cell where
  | left | right
  deriving DecidableEq, Repr

/-- Two squares sharing the vertically oriented middle edge. -/
def complex : CellComplex Vertex Edge Cell where
  edgeSource
    | .bottomLeft => .bottomLeft
    | .bottomRight => .bottomMiddle
    | .leftSide => .bottomLeft
    | .shared => .bottomMiddle
    | .rightSide => .bottomRight
    | .topLeft => .topLeft
    | .topRight => .topMiddle
  edgeTarget
    | .bottomLeft => .bottomMiddle
    | .bottomRight => .bottomRight
    | .leftSide => .topLeft
    | .shared => .topMiddle
    | .rightSide => .topRight
    | .topLeft => .topMiddle
    | .topRight => .topRight
  boundary
    | .left =>
        [(.bottomLeft, 1), (.shared, 1), (.topLeft, -1), (.leftSide, -1)]
    | .right =>
        [(.bottomRight, 1), (.rightSide, 1), (.topRight, -1), (.shared, -1)]

/-- The shared incidence has opposite orientations in the two local cells. -/
theorem left_shared_coefficient :
    complex.coefficient Cell.left Edge.shared = 1 := by decide

theorem right_shared_coefficient :
    complex.coefficient Cell.right Edge.shared = -1 := by decide

/-- The shared edge is absent from the glued boundary chain. -/
theorem shared_cancels :
    complex.gluedCoefficient Cell.left Cell.right Edge.shared = 0 := by decide

/-- Representative exterior edges retain their signed boundary coefficients. -/
theorem bottom_left_survives :
    complex.gluedCoefficient Cell.left Cell.right Edge.bottomLeft = 1 := by decide

theorem bottom_right_survives :
    complex.gluedCoefficient Cell.left Cell.right Edge.bottomRight = 1 := by decide

theorem top_left_survives :
    complex.gluedCoefficient Cell.left Cell.right Edge.topLeft = -1 := by decide

theorem top_right_survives :
    complex.gluedCoefficient Cell.left Cell.right Edge.topRight = -1 := by decide

/-- Complete classification: exactly the internal shared edge has coefficient zero. -/
theorem glued_boundary_classification (edge : Edge) :
    complex.gluedCoefficient Cell.left Cell.right edge =
      match edge with
      | .bottomLeft | .bottomRight | .rightSide => 1
      | .leftSide | .topLeft | .topRight => -1
      | .shared => 0 := by
  cases edge <;> decide

end TwoSquareComplex
end IncRQM
