import IncRQM.Analytic.Wilson

/-!
# Certified cell complexes

The chain condition is bundled with the combinatorial data, so downstream
physics cannot accidentally use a malformed 2-complex as a lattice.
-/

namespace IncRQM

universe u v w

/-- A cell complex carrying a checked `∂₁∂₂ = 0` certificate. -/
structure CertifiedCellComplex
    (Vertex : Type u) (Edge : Type v) (Cell : Type w)
    [DecidableEq Vertex] where
  toCellComplex : CellComplex Vertex Edge Cell
  boundarySquareZero : toCellComplex.BoundarySquareZero

namespace CertifiedCellComplex

instance {Vertex : Type u} {Edge : Type v} {Cell : Type w}
    [DecidableEq Vertex] : Coe (CertifiedCellComplex Vertex Edge Cell)
      (CellComplex Vertex Edge Cell) := ⟨toCellComplex⟩

theorem boundary_boundary_zero
    {Vertex : Type u} {Edge : Type v} {Cell : Type w}
    [DecidableEq Vertex]
    (complex : CertifiedCellComplex Vertex Edge Cell)
    (cell : Cell) (vertex : Vertex) :
    complex.toCellComplex.boundaryBoundaryCoefficient cell vertex = 0 :=
  complex.boundarySquareZero cell vertex

end CertifiedCellComplex

namespace TwoSquareComplex

def certified : CertifiedCellComplex Vertex Edge Cell where
  toCellComplex := complex
  boundarySquareZero := boundary_square_zero

theorem certified_boundary_zero (cell : Cell) (vertex : Vertex) :
    certified.toCellComplex.boundaryBoundaryCoefficient cell vertex = 0 :=
  certified.boundary_boundary_zero cell vertex

end TwoSquareComplex
end IncRQM
