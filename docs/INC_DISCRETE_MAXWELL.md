# Inc discrete Maxwell milestone

## Result

The project now derives the finite sourced discrete Maxwell equation directly
from boundary data of the existing Inc Lean implementation.

For a finite selection of Inc edge and cell identifiers, the adapter defines

```text
B(c,e) = signed multiplicity of e in ∂c
F(c)   = Σₑ B(c,e) A(e)
S[A]   = 1/2 Σ_c F(c)² - Σₑ J(e)A(e)
```

For a perturbation of one edge potential,

```text
A ↦ A + t δₑ
```

Lean proves the exact finite-difference identity

```text
S[A + tδₑ] - S[A]
  = t ((BᵀBA)(e) - J(e))
    + t²/2 Σ_c B(c,e)².
```

Consequently, vanishing first variation at every edge is equivalent to

```text
Bᵀ B A = J.
```

This is the finite incidence form of the sourced abelian lattice Maxwell
equation.

## Inc integration evidence

[`IncRQM/Inc/Adapter.lean`](../IncRQM/Inc/Adapter.lean) imports the actual
`IncidenceCore.Incidence`, `Endpoint`, `Sign`, and multiplicity definitions from
the sibling Inc project. It proves that the checked Inc simplex face is mapped
to

```text
+e12 -e02 +e01
```

without dropping its orientation or multiplicity. The source simplex's own
checked `∂² = 0` theorem is retained as evidence.

[`IncRQM/Physics/DiscreteMaxwell.lean`](../IncRQM/Physics/DiscreteMaxwell.lean)
contains the general finite theorem. Its concrete Inc-simplex instance proves

```text
F = A(e01) - A(e02) + A(e12)
(BᵀF)(e01) =  F
(BᵀF)(e02) = -F
(BᵀF)(e12) =  F
```

and hence that the vacuum Maxwell equation on that one-face lattice is
equivalent to zero face curvature.

## Refinement

[`IncRQM/Physics/Refinement.lean`](../IncRQM/Physics/Refinement.lean) defines a
refinement by a potential prolongation `P` satisfying the commuting condition

```text
B_f P = B_c.
```

Lean proves that this condition preserves curvature and the quadratic Maxwell
action. If coarse and fine currents have equal coupling on every prolonged
potential, it also preserves the sourced action and every finite directional
variation experiment.

The concrete Inc-simplex refinement duplicates each physical edge into two
fine slots and assigns half the coarse potential to each slot. Its curvature,
action, source coupling, and sourced action are all checked to agree exactly
with the coarse lattice.

## Local continuum limit

[`IncRQM/Physics/ContinuumLimit.lean`](../IncRQM/Physics/ContinuumLimit.lean)
models a square plaquette of spacing `h` in a constant continuum field `F`.
Its holonomy angle is `h²F`. Lean proves

```text
lim h→0, h≠0  (1 - cos(h²F)) / h⁴ = F² / 2.
```

This is the local convergence of the normalized U(1) Wilson density to the
continuum Maxwell density. The theorem is also specialized to the repeated
dyadic refinement sequence `hₙ = 2⁻ⁿ`.

## Nonuniform finite-field error bound

[`IncRQM/Physics/GlobalError.lean`](../IncRQM/Physics/GlobalError.lean) uses a
certified cosine Taylor remainder. For every cell satisfying `|h²F_c| ≤ 1`, it
proves

```text
|(1-cos(h²F_c))/h⁴ - F_c²/2|
  ≤ h⁴ |F_c|⁴ (5/96).
```

For any finite, nonuniform collection of Inc cell fields this is summed to

```text
|S_W(h,F) - S_M(F)|
  ≤ h⁴ (5/96) Σ_c |F_c|⁴.
```

The right-hand side is separately proved to tend to zero with `h`. This gives
a quantitative global action-density consistency estimate on finite sampled
fields, rather than only a pointwise constant-field limit.

## Gauge-fixed solution stability

[`IncRQM/Physics/Stability.lean`](../IncRQM/Physics/Stability.lean) proves that
the finite Inc Maxwell residual is additive and homogeneous, then bundles
`BᵀB` as a continuous linear operator. Given a gauge-fixed coercivity
certificate

```text
α ‖e‖ ≤ ‖BᵀB e‖,   α > 0,
```

an approximate solution with residual at most `ε` satisfies

```text
‖A_h - A*‖ ≤ ε / α.
```

The Inc simplex example explicitly fixes the gauge to one physical curvature
coordinate. On that slice the reduced operator is the identity and has
stability constant `α=1`.

## Claim boundary

This milestone is a general theorem for arbitrary **finite selections** of
edges and cells from an Inc carrier. It derives the quadratic abelian lattice
equation, the local constant-field continuum density limit, and an `O(h⁴)`
global action error bound for finite nonuniform field samples. It does not yet
prove convergence of lattice minimizers/solutions to the continuum Maxwell
PDE with concrete geometric interpolation and boundary conditions. The
abstract residual-to-solution stability step is now checked, but a uniform
coercivity constant for a growing geometric mesh is still required. It does
not cover
nonabelian fields, fermions, or gravity.
