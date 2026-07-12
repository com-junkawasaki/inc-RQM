import IncRQM.Cell.Boundary

/-!
# From signed boundary chains to group-valued holonomy

For the concrete integer phase group, a signed edge occurrence `(e,n)` is
evaluated as the phase with angle `n * A(e)`.  Multiplying these phases is the
group-valued version of the linear boundary-angle evaluation.
-/

namespace IncRQM

universe u v w

open scoped AbelianGaugeGroup

namespace CellComplex

/-- Group-valued evaluation of a signed cell boundary. -/
def boundaryPhase
    {Vertex : Type u} {Edge : Type v} {Cell : Type w}
    (complex : CellComplex Vertex Edge Cell)
    (edgeAngle : Edge → Int) (cell : Cell) : IntegerPhase :=
  (complex.boundary cell).foldl
    (fun total occurrence => total * ⟨occurrence.2 * edgeAngle occurrence.1⟩) 1

/-- The phase evaluation is exactly the lift of the linear integer evaluation. -/
theorem boundaryPhase_angle
    {Vertex : Type u} {Edge : Type v} {Cell : Type w}
    (complex : CellComplex Vertex Edge Cell)
    (edgeAngle : Edge → Int) (cell : Cell) :
    (complex.boundaryPhase edgeAngle cell).angle =
      complex.boundaryAngle edgeAngle cell := by
  unfold boundaryPhase boundaryAngle
  generalize complex.boundary cell = boundary
  have fold_agrees : ∀ (boundary : List (Edge × Int))
      (phase : IntegerPhase) (angle : Int), phase.angle = angle →
      (boundary.foldl
        (fun total occurrence => total * ⟨occurrence.2 * edgeAngle occurrence.1⟩)
        phase).angle =
      boundary.foldl
        (fun total occurrence => total + occurrence.2 * edgeAngle occurrence.1)
        angle := by
    intro boundary
    induction boundary with
    | nil => intro phase angle h; exact h
    | cons occurrence rest ih =>
        intro phase angle h
        simp only [List.foldl_cons]
        apply ih
        simp [h]
  exact fold_agrees boundary 1 0 rfl

end CellComplex

namespace TwoSquareComplex

/-- Link field induced by the seven oriented edge-angle labels. -/
def linkField (angle : Edge → Int) : LinkField Vertex IntegerPhase
  | .bottomLeft, .bottomMiddle => ⟨angle Edge.bottomLeft⟩
  | .bottomMiddle, .bottomRight => ⟨angle Edge.bottomRight⟩
  | .bottomLeft, .topLeft => ⟨angle Edge.leftSide⟩
  | .bottomMiddle, .topMiddle => ⟨angle Edge.shared⟩
  | .bottomRight, .topRight => ⟨angle Edge.rightSide⟩
  | .topLeft, .topMiddle => ⟨angle Edge.topLeft⟩
  | .topMiddle, .topRight => ⟨angle Edge.topRight⟩
  | .bottomMiddle, .bottomLeft => ⟨-angle Edge.bottomLeft⟩
  | .bottomRight, .bottomMiddle => ⟨-angle Edge.bottomRight⟩
  | .topLeft, .bottomLeft => ⟨-angle Edge.leftSide⟩
  | .topMiddle, .bottomMiddle => ⟨-angle Edge.shared⟩
  | .topRight, .bottomRight => ⟨-angle Edge.rightSide⟩
  | .topMiddle, .topLeft => ⟨-angle Edge.topLeft⟩
  | .topRight, .topMiddle => ⟨-angle Edge.topRight⟩
  | _, _ => 1

def leftLoop : List Vertex :=
  [.bottomMiddle, .topMiddle, .topLeft, .bottomLeft]

def rightLoop : List Vertex :=
  [.bottomRight, .topRight, .topMiddle, .bottomMiddle]

theorem leftLoop_closed : IsClosedAt Vertex.bottomLeft leftLoop := rfl

theorem rightLoop_closed : IsClosedAt Vertex.bottomMiddle rightLoop := rfl

/-- The left cell boundary-chain phase equals its path holonomy. -/
theorem left_boundaryPhase_eq_pathHolonomy (angle : Edge → Int) :
    complex.boundaryPhase angle Cell.left =
      pathHolonomy (linkField angle) Vertex.bottomLeft leftLoop := by
  apply IntegerPhase.ext
  rw [CellComplex.boundaryPhase_angle, left_boundary_angle]
  simp [leftLoop, pathHolonomy, linkField]
  omega

/-- The right cell boundary-chain phase equals its path holonomy. -/
theorem right_boundaryPhase_eq_pathHolonomy (angle : Edge → Int) :
    complex.boundaryPhase angle Cell.right =
      pathHolonomy (linkField angle) Vertex.bottomMiddle rightLoop := by
  apply IntegerPhase.ext
  rw [CellComplex.boundaryPhase_angle, right_boundary_angle]
  simp [rightLoop, pathHolonomy, linkField]
  omega

/-- Both presentations of each local curvature agree simultaneously. -/
theorem boundaryPhase_path_pair (angle : Edge → Int) :
    complex.boundaryPhase angle Cell.left =
        pathHolonomy (linkField angle) Vertex.bottomLeft leftLoop ∧
    complex.boundaryPhase angle Cell.right =
        pathHolonomy (linkField angle) Vertex.bottomMiddle rightLoop :=
  ⟨left_boundaryPhase_eq_pathHolonomy angle,
    right_boundaryPhase_eq_pathHolonomy angle⟩

end TwoSquareComplex
end IncRQM
