import IncRQM.Physics.ContinuumLimit

/-!
# Quantitative global Wilson-to-Maxwell error

The local continuum limit is strengthened to a uniform error estimate using
Mathlib's certified cosine Taylor bound. Summing that estimate gives a global
bound for arbitrary nonuniform field samples on every finite Inc cell set.
-/

namespace IncRQM

open scoped BigOperators

namespace GlobalError

/-- Certified local truncation error, valid when the plaquette angle is small. -/
theorem scaledWilsonDensity_error
    (field spacing : ℝ) (spacing_ne : spacing ≠ 0)
    (small : |spacing ^ 2 * field| ≤ 1) :
    |ContinuumLimit.scaledWilsonDensity field spacing - field ^ 2 / 2| ≤
      spacing ^ 4 * |field| ^ 4 * (5 / 96 : ℝ) := by
  have hsquare : 0 < spacing ^ 2 := sq_pos_of_ne_zero spacing_ne
  have hpos : 0 < spacing ^ 4 := by
    nlinarith [sq_pos_of_ne_zero hsquare.ne']
  have hcos := Real.cos_bound small
  have hrearrange :
      ContinuumLimit.scaledWilsonDensity field spacing - field ^ 2 / 2 =
        -(Real.cos (spacing ^ 2 * field) -
          (1 - (spacing ^ 2 * field) ^ 2 / 2)) / spacing ^ 4 := by
    unfold ContinuumLimit.scaledWilsonDensity
    field_simp
    ring
  rw [hrearrange, abs_div, abs_neg, abs_of_pos hpos]
  apply (div_le_iff₀ hpos).2
  calc
    |Real.cos (spacing ^ 2 * field) -
        (1 - (spacing ^ 2 * field) ^ 2 / 2)| ≤
        |spacing ^ 2 * field| ^ 4 * (5 / 96 : ℝ) := hcos
    _ = (spacing ^ 4 * |field| ^ 4 * (5 / 96 : ℝ)) * spacing ^ 4 := by
      rw [abs_mul, abs_pow]
      have habssq : |spacing| ^ 2 = spacing ^ 2 := sq_abs spacing
      rw [habssq]
      ring

variable {Cell : Type*} [Fintype Cell]

/-- Sum of normalized Wilson densities for nonuniform cell field samples. -/
noncomputable def globalWilsonDensity
    (field : Cell → ℝ) (spacing : ℝ) : ℝ :=
  ∑ cell, ContinuumLimit.scaledWilsonDensity (field cell) spacing

/-- Corresponding sampled continuum Maxwell density. -/
noncomputable def globalMaxwellDensity (field : Cell → ℝ) : ℝ :=
  ∑ cell, field cell ^ 2 / 2

/-- Explicit `O(h⁴)` global action-density error on any finite Inc cell set. -/
theorem globalWilsonDensity_error
    (field : Cell → ℝ) (spacing : ℝ) (spacing_ne : spacing ≠ 0)
    (small : ∀ cell, |spacing ^ 2 * field cell| ≤ 1) :
    |globalWilsonDensity field spacing - globalMaxwellDensity field| ≤
      spacing ^ 4 * (5 / 96 : ℝ) * ∑ cell, |field cell| ^ 4 := by
  unfold globalWilsonDensity globalMaxwellDensity
  rw [← Finset.sum_sub_distrib]
  calc
    |∑ cell, (ContinuumLimit.scaledWilsonDensity (field cell) spacing -
        field cell ^ 2 / 2)| ≤
        ∑ cell, |ContinuumLimit.scaledWilsonDensity (field cell) spacing -
          field cell ^ 2 / 2| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ cell, spacing ^ 4 * |field cell| ^ 4 * (5 / 96 : ℝ) := by
      apply Finset.sum_le_sum
      intro cell _
      exact scaledWilsonDensity_error (field cell) spacing spacing_ne (small cell)
    _ = spacing ^ 4 * (5 / 96 : ℝ) * ∑ cell, |field cell| ^ 4 := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro cell _
      ring

/-- With uniformly bounded fourth moments, the global error tends to zero. -/
theorem global_error_bound_tendsto_zero (bound : ℝ) :
    Filter.Tendsto (fun spacing : ℝ => spacing ^ 4 * (5 / 96 : ℝ) * bound)
      (nhds 0) (nhds 0) := by
  have hid : Filter.Tendsto (fun spacing : ℝ => spacing) (nhds 0) (nhds 0) :=
    Filter.tendsto_id
  convert ((hid.pow 4).mul_const (5 / 96 : ℝ)).mul_const bound using 1
  all_goals norm_num

end GlobalError
end IncRQM
