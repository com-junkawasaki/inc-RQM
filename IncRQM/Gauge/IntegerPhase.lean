import IncRQM.Gauge.Composition

/-!
# A concrete discrete phase model

`IntegerPhase` is the additive universal-cover model of a phase, presented
through the multiplicative interface used by the gauge core.  Multiplication
therefore means addition of angles, identity means zero, and inverse means
negation.  A later analytic layer may map it to `U(1)` by `n ↦ exp(i n θ₀)`.
-/

namespace IncRQM

open scoped AbelianGaugeGroup

/-- Integer-valued angle labels, kept distinct from unrelated integers. -/
structure IntegerPhase where
  angle : Int
  deriving DecidableEq, Repr

namespace IntegerPhase

theorem ext {a b : IntegerPhase} (h : a.angle = b.angle) : a = b := by
  cases a
  cases b
  cases h
  rfl

instance : AbelianGaugeGroup IntegerPhase where
  one := ⟨0⟩
  mul a b := ⟨a.angle + b.angle⟩
  inv a := ⟨-a.angle⟩
  mul_assoc := by
    intro a b c
    cases a; cases b; cases c
    simp [Int.add_assoc]
  mul_comm := by
    intro a b
    cases a; cases b
    simp [Int.add_comm]
  one_mul := by intro a; cases a; simp
  inv_mul := by
    intro a
    cases a with
    | mk angle =>
      change IntegerPhase.mk (-angle + angle) = IntegerPhase.mk 0
      congr
      omega
  inv_mul_distrib := by
    intro a b
    cases a with
    | mk angleA =>
      cases b with
      | mk angleB =>
        change IntegerPhase.mk (-(angleA + angleB)) =
          IntegerPhase.mk (-angleA + -angleB)
        congr
        omega
  inv_inv := by intro a; cases a; simp

@[simp] theorem one_angle : (1 : IntegerPhase).angle = 0 := rfl

@[simp] theorem mul_angle (a b : IntegerPhase) :
    (a * b).angle = a.angle + b.angle := rfl

@[simp] theorem inv_angle (a : IntegerPhase) :
    a⁻¹.angle = -a.angle := rfl

/-- A local frame shift changes an edge angle by `-χ(source) + χ(target)`. -/
theorem gaugeTransform_angle
    {V : Type} (frame : V → IntegerPhase)
    (field : LinkField V IntegerPhase) (source target : V) :
    (gaugeTransform frame field source target).angle =
      - (frame source).angle + (field source target).angle +
        (frame target).angle := rfl

/-- Concrete edge labels for the two-arm AB incidence diagram. -/
def abField (upperIn upperOut lowerIn lowerOut : Int) :
    LinkField ABVertex IntegerPhase
  | .source, .upper => ⟨upperIn⟩
  | .upper, .target => ⟨upperOut⟩
  | .source, .lower => ⟨lowerIn⟩
  | .lower, .target => ⟨lowerOut⟩
  | .target, .lower => ⟨-lowerOut⟩
  | .lower, .source => ⟨-lowerIn⟩
  | _, _ => 1

theorem abField_reverse_on_lower
    (upperIn upperOut lowerIn lowerOut : Int) :
    (abField upperIn upperOut lowerIn lowerOut ABVertex.target ABVertex.lower) =
      (abField upperIn upperOut lowerIn lowerOut ABVertex.lower ABVertex.target)⁻¹ := rfl

/-- The boundary Wilson angle is upper-arm angle minus lower-arm angle. -/
theorem ab_boundary_angle
    (upperIn upperOut lowerIn lowerOut : Int) :
    (pathHolonomy (abField upperIn upperOut lowerIn lowerOut)
      ABVertex.source ABVertex.boundaryLoop).angle =
        upperIn + upperOut - lowerOut - lowerIn := by
  simp [ABVertex.boundaryLoop, pathHolonomy, abField]
  omega

/-- The relative two-arm phase is lower-arm angle minus upper-arm angle. -/
theorem ab_relative_angle
    (upperIn upperOut lowerIn lowerOut : Int) :
    (relativeHolonomy (abField upperIn upperOut lowerIn lowerOut)
      ABVertex.source ABVertex.upperPath ABVertex.lowerPath).angle =
        lowerIn + lowerOut - upperIn - upperOut := by
  simp [relativeHolonomy, ABVertex.upperPath, ABVertex.lowerPath,
    pathHolonomy, abField]
  omega

/-- The concrete relative phase remains unchanged by arbitrary local shifts. -/
theorem ab_relative_angle_gauge_invariant
    (frame : ABVertex → IntegerPhase)
    (upperIn upperOut lowerIn lowerOut : Int) :
    (relativeHolonomy
      (gaugeTransform frame (abField upperIn upperOut lowerIn lowerOut))
      ABVertex.source ABVertex.upperPath ABVertex.lowerPath).angle =
    (relativeHolonomy (abField upperIn upperOut lowerIn lowerOut)
      ABVertex.source ABVertex.upperPath ABVertex.lowerPath).angle := by
  rw [ABVertex.relative_gauge_invariant]

end IntegerPhase
end IncRQM
