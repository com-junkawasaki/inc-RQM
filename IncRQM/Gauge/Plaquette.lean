import IncRQM.Measurement.Relative

/-!
# Plaquette curvature and Wilson action data

A plaquette is a closed incidence boundary.  Its curvature is its boundary
holonomy.  Applying any class function to that curvature gives a local action
density; in the abelian case no additional conjugacy hypothesis is needed.
-/

namespace IncRQM

universe u v w

open scoped AbelianGaugeGroup

/-- A finite closed boundary based at one incidence. -/
structure Plaquette (V : Type u) where
  source : V
  boundary : List V
  closed : IsClosedAt source boundary

namespace Plaquette

/-- Discrete curvature carried by a plaquette. -/
def curvature
    {V : Type u} {G : Type v} [AbelianGaugeGroup G]
    (plaquette : Plaquette V) (field : LinkField V G) : G :=
  pathHolonomy field plaquette.source plaquette.boundary

/-- Plaquette curvature is invariant under local abelian gauge frames. -/
theorem curvature_gauge_invariant
    {V : Type u} {G : Type v} [AbelianGaugeGroup G]
    (plaquette : Plaquette V) (frame : V → G) (field : LinkField V G) :
    plaquette.curvature (gaugeTransform frame field) = plaquette.curvature field :=
  closed_pathHolonomy_gauge_invariant frame field plaquette.source
    plaquette.boundary plaquette.closed

/-- A local Wilson-style density obtained from curvature. -/
def density
    {V : Type u} {G : Type v} {Weight : Type w} [AbelianGaugeGroup G]
    (weight : G → Weight) (plaquette : Plaquette V)
    (field : LinkField V G) : Weight :=
  weight (plaquette.curvature field)

theorem density_gauge_invariant
    {V : Type u} {G : Type v} {Weight : Type w} [AbelianGaugeGroup G]
    (weight : G → Weight) (plaquette : Plaquette V)
    (frame : V → G) (field : LinkField V G) :
    plaquette.density weight (gaugeTransform frame field) =
      plaquette.density weight field := by
  unfold density
  rw [plaquette.curvature_gauge_invariant]

/-- The unsummed local terms of a finite lattice action. -/
def actionTerms
    {V : Type u} {G : Type v} {Weight : Type w} [AbelianGaugeGroup G]
    (weight : G → Weight) (plaquettes : List (Plaquette V))
    (field : LinkField V G) : List Weight :=
  plaquettes.map fun plaquette => plaquette.density weight field

/-- Every local term of a finite Wilson action is gauge invariant. -/
theorem actionTerms_gauge_invariant
    {V : Type u} {G : Type v} {Weight : Type w} [AbelianGaugeGroup G]
    (weight : G → Weight) (plaquettes : List (Plaquette V))
    (frame : V → G) (field : LinkField V G) :
    actionTerms weight plaquettes (gaugeTransform frame field) =
      actionTerms weight plaquettes field := by
  induction plaquettes with
  | nil => rfl
  | cons plaquette rest ih =>
      change plaquette.density weight (gaugeTransform frame field) ::
          actionTerms weight rest (gaugeTransform frame field) =
        plaquette.density weight field :: actionTerms weight rest field
      rw [plaquette.density_gauge_invariant, ih]

end Plaquette

/-- Four vertices of one oriented square cell. -/
inductive SquareVertex where
  | southwest
  | southeast
  | northeast
  | northwest
  deriving DecidableEq, Repr

namespace SquareVertex

def square : Plaquette SquareVertex where
  source := .southwest
  boundary := [.southeast, .northeast, .northwest, .southwest]
  closed := rfl

/-- Integer link angles on the four positively oriented boundary edges. -/
def phaseField (south east north west : Int) :
    LinkField SquareVertex IntegerPhase
  | .southwest, .southeast => ⟨south⟩
  | .southeast, .northeast => ⟨east⟩
  | .northeast, .northwest => ⟨north⟩
  | .northwest, .southwest => ⟨west⟩
  | _, _ => 1

/-- In the universal-cover phase model, curvature is the oriented edge sum. -/
theorem square_curvature_angle (south east north west : Int) :
    (square.curvature (phaseField south east north west)).angle =
      south + east + north + west := by
  simp [square, Plaquette.curvature, phaseField, pathHolonomy]
  omega

/-- The computed square curvature survives arbitrary vertex-frame shifts. -/
theorem square_curvature_angle_gauge_invariant
    (frame : SquareVertex → IntegerPhase) (south east north west : Int) :
    (square.curvature
      (gaugeTransform frame (phaseField south east north west))).angle =
      south + east + north + west := by
  rw [square.curvature_gauge_invariant]
  exact square_curvature_angle south east north west

end SquareVertex
end IncRQM
