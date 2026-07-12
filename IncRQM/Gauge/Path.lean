/-!
# Gauge comparison data on incidence paths

`LinkField V G` assigns a comparison element to every oriented pair of
incidences.  For electromagnetism `G` is `U(1)`.  We state the core results for
an arbitrary commutative group: this isolates the algebra used by the U(1)
argument without committing the combinatorial layer to a representation of
complex phases.
-/

namespace IncRQM

universe u v

/-- The exact algebraic interface used by the abelian gauge proofs. -/
class AbelianGaugeGroup (G : Type v) where
  one : G
  mul : G → G → G
  inv : G → G
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  mul_comm : ∀ a b, mul a b = mul b a
  one_mul : ∀ a, mul one a = a
  inv_mul : ∀ a, mul (inv a) a = one
  inv_mul_distrib : ∀ a b, inv (mul a b) = mul (inv a) (inv b)
  inv_inv : ∀ a, inv (inv a) = a

namespace AbelianGaugeGroup

scoped instance {G : Type v} [AbelianGaugeGroup G] : One G := ⟨one⟩
scoped instance {G : Type v} [AbelianGaugeGroup G] : Mul G := ⟨mul⟩
scoped instance {G : Type v} [AbelianGaugeGroup G] : Inv G := ⟨inv⟩
@[simp] theorem mul_assoc' {G : Type v} [AbelianGaugeGroup G] (a b c : G) :
    (a * b) * c = a * (b * c) := AbelianGaugeGroup.mul_assoc a b c

@[simp] theorem one_mul' {G : Type v} [AbelianGaugeGroup G] (a : G) :
    1 * a = a := AbelianGaugeGroup.one_mul a

@[simp] theorem inv_mul' {G : Type v} [AbelianGaugeGroup G] (a : G) :
    a⁻¹ * a = 1 := AbelianGaugeGroup.inv_mul a

theorem mul_comm' {G : Type v} [AbelianGaugeGroup G] (a b : G) :
    a * b = b * a := AbelianGaugeGroup.mul_comm a b

scoped instance {G : Type v} [AbelianGaugeGroup G] : Std.Associative (α := G) (· * ·) :=
  ⟨by intro a b c; exact mul_assoc' a b c⟩
scoped instance {G : Type v} [AbelianGaugeGroup G] : Std.Commutative (α := G) (· * ·) :=
  ⟨by intro a b; exact mul_comm' a b⟩

@[simp] theorem mul_one {G : Type v} [AbelianGaugeGroup G] (a : G) : a * 1 = a := by
  rw [mul_comm', one_mul']

@[simp] theorem mul_inv {G : Type v} [AbelianGaugeGroup G] (a : G) : a * a⁻¹ = 1 := by
  rw [mul_comm', inv_mul']

@[simp] theorem inv_mul_distrib' {G : Type v} [AbelianGaugeGroup G] (a b : G) :
    (a * b)⁻¹ = a⁻¹ * b⁻¹ := AbelianGaugeGroup.inv_mul_distrib a b

@[simp] theorem inv_inv' {G : Type v} [AbelianGaugeGroup G] (a : G) :
    a⁻¹⁻¹ = a := AbelianGaugeGroup.inv_inv a

end AbelianGaugeGroup

open scoped AbelianGaugeGroup

/-- Group-valued comparison data between incidence endpoints. -/
abbrev LinkField (V : Type u) (G : Type v) := V → V → G

/-- A local change of frame at each incidence endpoint. -/
def gaugeTransform {V : Type u} {G : Type v} [AbelianGaugeGroup G]
    (frame : V → G) (field : LinkField V G) : LinkField V G :=
  fun source target => (frame source)⁻¹ * field source target * frame target

/-- Ordered product along a vertex path beginning at `source`. -/
def pathHolonomy {V : Type u} {G : Type v} [AbelianGaugeGroup G]
    (field : LinkField V G) : V → List V → G
  | _, [] => 1
  | source, target :: rest =>
      field source target * pathHolonomy field target rest

@[simp] theorem pathHolonomy_nil {V : Type u} {G : Type v} [AbelianGaugeGroup G]
    (field : LinkField V G) (source : V) :
    pathHolonomy field source [] = 1 := rfl

@[simp] theorem pathHolonomy_cons {V : Type u} {G : Type v} [AbelianGaugeGroup G]
    (field : LinkField V G) (source target : V) (rest : List V) :
    pathHolonomy field source (target :: rest) =
      field source target * pathHolonomy field target rest := rfl

/-- In an abelian gauge theory, internal frame factors telescope. -/
theorem pathHolonomy_gauge_covariant
    {V : Type u} {G : Type v} [AbelianGaugeGroup G]
    (frame : V → G) (field : LinkField V G) :
    ∀ (source : V) (path : List V),
      pathHolonomy (gaugeTransform frame field) source path =
        (frame source)⁻¹ * pathHolonomy field source path *
          frame (path.getLastD source) := by
  intro source path
  induction path generalizing source with
  | nil => simp [pathHolonomy]
  | cons target rest ih =>
      cases rest with
      | nil =>
          simp [pathHolonomy, gaugeTransform, AbelianGaugeGroup.mul_comm']
      | cons next tail =>
          change gaugeTransform frame field source target *
              pathHolonomy (gaugeTransform frame field) target (next :: tail) = _
          rw [ih target]
          simp only [gaugeTransform]
          rw [show (target :: next :: tail).getLastD source =
              (next :: tail).getLastD target by rfl]
          change ((frame source)⁻¹ * field source target * frame target) *
              ((frame target)⁻¹ * pathHolonomy field target (next :: tail) *
                frame ((next :: tail).getLastD target)) =
            (frame source)⁻¹ *
                (field source target * pathHolonomy field target (next :: tail)) *
              frame ((next :: tail).getLastD target)
          calc
            ((frame source)⁻¹ * field source target * frame target) *
              ((frame target)⁻¹ * pathHolonomy field target (next :: tail) *
                  frame ((next :: tail).getLastD target)) =
              ((frame target)⁻¹ * frame target) *
                ((frame source)⁻¹ *
                    (field source target * pathHolonomy field target (next :: tail)) *
                  frame ((next :: tail).getLastD target)) := by ac_rfl
            _ = _ := by simp

/-- A closed path is represented by a nonempty tail ending at its source. -/
def IsClosedAt {V : Type u} (source : V) (path : List V) : Prop :=
  path.getLastD source = source

/-- Wilson-loop holonomy is independent of all local U(1) frame choices. -/
theorem closed_pathHolonomy_gauge_invariant
    {V : Type u} {G : Type v} [AbelianGaugeGroup G]
    (frame : V → G) (field : LinkField V G)
    (source : V) (path : List V) (closed : IsClosedAt source path) :
    pathHolonomy (gaugeTransform frame field) source path =
      pathHolonomy field source path := by
  rw [pathHolonomy_gauge_covariant, closed]
  calc
    (frame source)⁻¹ * pathHolonomy field source path * frame source =
        ((frame source)⁻¹ * frame source) * pathHolonomy field source path := by
          ac_rfl
    _ = pathHolonomy field source path := by simp

/-- Relative phase between two paths with common endpoints. -/
def relativeHolonomy {V : Type u} {G : Type v} [AbelianGaugeGroup G]
    (field : LinkField V G) (source : V) (first second : List V) : G :=
  (pathHolonomy field source first)⁻¹ * pathHolonomy field source second

/-- Two-path interference data is gauge invariant when endpoints agree. -/
theorem relativeHolonomy_gauge_invariant
    {V : Type u} {G : Type v} [AbelianGaugeGroup G]
    (frame : V → G) (field : LinkField V G) (source : V)
    (first second : List V)
    (sameTarget : first.getLastD source = second.getLastD source) :
    relativeHolonomy (gaugeTransform frame field) source first second =
      relativeHolonomy field source first second := by
  simp only [relativeHolonomy, pathHolonomy_gauge_covariant]
  rw [sameTarget]
  let start := frame source
  let finish := frame (second.getLastD source)
  let left := pathHolonomy field source first
  let right := pathHolonomy field source second
  change ((start⁻¹ * left * finish)⁻¹ * (start⁻¹ * right * finish)) = left⁻¹ * right
  rw [AbelianGaugeGroup.inv_mul_distrib', AbelianGaugeGroup.inv_mul_distrib']
  rw [AbelianGaugeGroup.inv_inv']
  calc
    (start * left⁻¹ * finish⁻¹) * (start⁻¹ * right * finish) =
        (start * start⁻¹) * (finish⁻¹ * finish) * (left⁻¹ * right) := by ac_rfl
    _ = left⁻¹ * right := by simp

end IncRQM
