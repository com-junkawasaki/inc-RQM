import IncRQM.Gauge.Plaquette

/-!
# Plaquette gluing and internal-boundary cancellation

Adjacent oriented plaquettes traverse their shared edge in opposite directions.
The corresponding link factors are inverses, so their product disappears from
the curvature of the glued region.
-/

namespace IncRQM

universe u

open scoped AbelianGaugeGroup

/-- Algebraic gluing law: an oppositely oriented shared boundary cancels. -/
theorem glue_curvature_cancel
    {G : Type u} [AbelianGaugeGroup G]
    (leftOuter shared rightOuter : G) :
    (leftOuter * shared) * (shared⁻¹ * rightOuter) =
      leftOuter * rightOuter := by
  calc
    (leftOuter * shared) * (shared⁻¹ * rightOuter) =
        (shared * shared⁻¹) * (leftOuter * rightOuter) := by ac_rfl
    _ = leftOuter * rightOuter := by simp

/-- Curvature data split into exterior and shared-boundary contributions. -/
structure AdjacentCurvatures (G : Type u) [AbelianGaugeGroup G] where
  leftOuter : G
  shared : G
  rightOuter : G

namespace AdjacentCurvatures

def left {G : Type u} [AbelianGaugeGroup G] (c : AdjacentCurvatures G) : G :=
  c.leftOuter * c.shared

def right {G : Type u} [AbelianGaugeGroup G] (c : AdjacentCurvatures G) : G :=
  c.shared⁻¹ * c.rightOuter

def glued {G : Type u} [AbelianGaugeGroup G] (c : AdjacentCurvatures G) : G :=
  c.leftOuter * c.rightOuter

theorem local_product_eq_glued
    {G : Type u} [AbelianGaugeGroup G] (c : AdjacentCurvatures G) :
    c.left * c.right = c.glued :=
  glue_curvature_cancel c.leftOuter c.shared c.rightOuter

/-- Local changes of the shared edge do not change glued curvature. -/
theorem glued_independent_of_shared
    {G : Type u} [AbelianGaugeGroup G]
    (leftOuter rightOuter firstShared secondShared : G) :
    (AdjacentCurvatures.mk leftOuter firstShared rightOuter).glued =
      (AdjacentCurvatures.mk leftOuter secondShared rightOuter).glued := rfl

end AdjacentCurvatures

namespace IntegerPhase

/-- Two square cells with the shared edge carrying opposite orientations. -/
def adjacentSquares
    (leftSouth leftWest leftNorth shared
      rightSouth rightEast rightNorth : Int) :
    AdjacentCurvatures IntegerPhase where
  leftOuter := ⟨leftSouth + leftWest + leftNorth⟩
  shared := ⟨shared⟩
  rightOuter := ⟨rightSouth + rightEast + rightNorth⟩

theorem adjacent_left_angle
    (leftSouth leftWest leftNorth shared
      rightSouth rightEast rightNorth : Int) :
    (adjacentSquares leftSouth leftWest leftNorth shared
      rightSouth rightEast rightNorth).left.angle =
      leftSouth + leftWest + leftNorth + shared := rfl

theorem adjacent_right_angle
    (leftSouth leftWest leftNorth shared
      rightSouth rightEast rightNorth : Int) :
    (adjacentSquares leftSouth leftWest leftNorth shared
      rightSouth rightEast rightNorth).right.angle =
      -shared + (rightSouth + rightEast + rightNorth) := rfl

/-- The shared integer angle cancels from the glued two-cell curvature. -/
theorem adjacent_glued_angle
    (leftSouth leftWest leftNorth shared
      rightSouth rightEast rightNorth : Int) :
    ((adjacentSquares leftSouth leftWest leftNorth shared
      rightSouth rightEast rightNorth).left *
      (adjacentSquares leftSouth leftWest leftNorth shared
        rightSouth rightEast rightNorth).right).angle =
      leftSouth + leftWest + leftNorth +
        (rightSouth + rightEast + rightNorth) := by
  rw [(adjacentSquares leftSouth leftWest leftNorth shared
    rightSouth rightEast rightNorth).local_product_eq_glued]
  rfl

end IntegerPhase
end IncRQM
