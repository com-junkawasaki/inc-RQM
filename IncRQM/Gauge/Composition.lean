import IncRQM.Gauge.Path

/-!
# Path composition and a finite Aharonov–Bohm diagram

This module connects the abstract gauge-invariance result to the smallest
two-arm incidence diagram.  No continuum or probabilistic claim is made: the
checked statement identifies its relative path phase with the holonomy of the
closed boundary walk.
-/

namespace IncRQM

universe u v

open scoped AbelianGaugeGroup

/-- Holonomy respects gluing (list concatenation) of paths. -/
theorem pathHolonomy_append
    {V : Type u} {G : Type v} [AbelianGaugeGroup G]
    (field : LinkField V G) : ∀ (source : V) (first second : List V),
    pathHolonomy field source (first ++ second) =
      pathHolonomy field source first *
        pathHolonomy field (first.getLastD source) second := by
  intro source first
  induction first generalizing source with
  | nil => intro second; simp
  | cons target rest ih =>
      intro second
      cases rest with
      | nil => simp
      | cons next tail =>
          change field source target *
              pathHolonomy field target ((next :: tail) ++ second) = _
          rw [ih target second]
          simp only [pathHolonomy_cons]
          rw [show (target :: next :: tail).getLastD source =
              (next :: tail).getLastD target by rfl]
          ac_rfl

/-- Physical oriented links assign the inverse comparison to the reverse edge. -/
def ReverseCompatible
    {V : Type u} {G : Type v} [AbelianGaugeGroup G]
    (field : LinkField V G) : Prop :=
  ∀ source target, field target source = (field source target)⁻¹

/-- Four incidences in the minimal two-arm AB experiment. -/
inductive ABVertex where
  | source
  | upper
  | lower
  | target
  deriving DecidableEq, Repr

namespace ABVertex

/-- Source-to-target path through the upper arm. -/
def upperPath : List ABVertex := [upper, target]

/-- Source-to-target path through the lower arm. -/
def lowerPath : List ABVertex := [lower, target]

/-- Upper arm followed by the reverse lower arm; a closed boundary walk. -/
def boundaryLoop : List ABVertex := [upper, target, lower, source]

theorem upper_lower_same_target :
    upperPath.getLastD source = lowerPath.getLastD source := rfl

theorem boundaryLoop_closed : IsClosedAt source boundaryLoop := rfl

/--
The relative phase of the two arms is the inverse Wilson holonomy of their
closed boundary.  This is the finite algebraic AB identity.
-/
theorem relative_eq_inverse_boundary
    {G : Type v} [AbelianGaugeGroup G]
    (field : LinkField ABVertex G) (reverse : ReverseCompatible field) :
    relativeHolonomy field source upperPath lowerPath =
      (pathHolonomy field source boundaryLoop)⁻¹ := by
  have hTargetLower : field target lower = (field lower target)⁻¹ :=
    reverse lower target
  have hLowerSource : field lower source = (field source lower)⁻¹ :=
    reverse source lower
  simp only [relativeHolonomy, upperPath, lowerPath, boundaryLoop,
    pathHolonomy_cons, pathHolonomy_nil]
  rw [hTargetLower, hLowerSource]
  simp only [AbelianGaugeGroup.mul_one, AbelianGaugeGroup.inv_mul_distrib',
    AbelianGaugeGroup.inv_inv']
  ac_rfl

/-- The finite AB relative phase is invariant under every local frame change. -/
theorem relative_gauge_invariant
    {G : Type v} [AbelianGaugeGroup G]
    (frame : ABVertex → G) (field : LinkField ABVertex G) :
    relativeHolonomy (gaugeTransform frame field) source upperPath lowerPath =
      relativeHolonomy field source upperPath lowerPath :=
  relativeHolonomy_gauge_invariant frame field source upperPath lowerPath
    upper_lower_same_target

/-- The same observable is also the gauge-invariant closed boundary holonomy. -/
theorem boundary_gauge_invariant
    {G : Type v} [AbelianGaugeGroup G]
    (frame : ABVertex → G) (field : LinkField ABVertex G) :
    pathHolonomy (gaugeTransform frame field) source boundaryLoop =
      pathHolonomy field source boundaryLoop :=
  closed_pathHolonomy_gauge_invariant frame field source boundaryLoop
    boundaryLoop_closed

end ABVertex
end IncRQM
