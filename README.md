# Inc–RQM

Lean 4 formalization of a deliberately staged Inc–RQM research program.  This
repository does **not** claim a completed physical unification.  It starts with
small results whose assumptions and physical interpretation are explicit.

The governing decision and claim boundary are recorded in
[`docs/ADR-0001-inc-rqm-finite-maxwell-foundation.md`](docs/ADR-0001-inc-rqm-finite-maxwell-foundation.md).

The finite abelian lattice-gauge prototype now has a scoped TRL 4 evidence
profile; see [`docs/TRL4.md`](docs/TRL4.md).  This rating does not extend to
gravity, the Standard Model, or a unified theory.

The next physics milestone is also checked: the actual Inc endpoint boundary
data now induces a finite boundary matrix, and variation of its quadratic
abelian action gives the sourced discrete Maxwell equation `BᵀBA = J`. See
[`docs/INC_DISCRETE_MAXWELL.md`](docs/INC_DISCRETE_MAXWELL.md).
Edge refinement is formalized by the commuting condition `B_f P = B_c`, with
checked preservation of curvature, action, source coupling, and variations.
For constant field strength, the normalized local Wilson density is proved to
converge to the continuum Maxwell density `F²/2` under `h → 0`, including the
dyadic refinement sequence.
For arbitrary finite nonuniform cell samples satisfying the small-plaquette
condition, the total action error has a checked `O(h⁴)` bound.
After gauge fixing, a coercivity certificate now converts Maxwell residual
error into a quantitative solution error `‖A_h-A*‖ ≤ ε/α`.

## Checked milestone 1: abelian lattice gauge core

`IncRQM/Gauge/Path.lean` defines group-valued comparison data on oriented
incidence paths and proves:

- gauge covariance of open-path holonomy;
- gauge invariance of closed-path (Wilson-loop) holonomy; and
- gauge invariance of the relative holonomy of two paths with common endpoints
  (the algebraic core needed by an Aharonov–Bohm interference model).
- compatibility of path gluing with multiplication of holonomies; and
- a checked four-incidence AB diagram in which the two-arm relative phase is
  the inverse holonomy of the closed boundary walk.
- a concrete integer-angle phase group (the discrete universal-cover model of
  `U(1)`), with computed AB boundary and relative phases and their checked
  gauge invariance.
- observer-indexed RQM records for arbitrary interference responses, with
  checked gauge invariance of both the response and the resulting record.
- plaquette curvature, local Wilson-style densities, and finite action-term
  lists, all with checked gauge invariance; a concrete square has curvature
  equal to its oriented integer edge-angle sum.
- gluing of adjacent plaquette curvatures, with a general proof that the
  oppositely oriented shared-boundary factor cancels and a computed two-square
  integer-phase example.
- an explicit finite incidence-cell complex with vertices, oriented edges,
  2-cells, and signed boundary multiplicities; its checked two-square gluing
  removes exactly the shared internal edge from the boundary chain.
- a vertex boundary operator with a checked `∂₁∂₂ = 0` theorem for both cells
  of the explicit complex, plus a linear integer-phase evaluation whose glued
  value is independent of the internal shared-edge angle.
- a group-valued evaluation of signed boundary chains and checked equivalence
  between that evaluation and vertex-path holonomy for both explicit cells.
- a direct adapter from the sibling Inc Lean implementation, preserving
  endpoint signs and multiplicities, and a general finite derivation of the
  sourced discrete Maxwell equation from first variation of the Inc action.

The proofs use an arbitrary commutative group, so they apply to `U(1)` once a
concrete complex-phase representation is connected.  They do not yet prove a
Maxwell continuum limit, the Born rule, or an experimental prediction.

## Verify

```bash
bash verify.sh
```

## Proof roadmap

1. Connect the checked four-incidence diagram to the existing Inc boundary representation.
2. Map the checked integer-angle model into analytic complex `U(1)` phases.
3. Instantiate the abstract interference response with the complex Born response.
4. Add an additive codomain and prove invariance of the summed Wilson action.
5. Generalize `∂² = 0` from the example to a certified cell-complex interface.
6. Define refinement maps and prove preservation of boundary and holonomy.
7. Compare the resulting discrete equations with lattice Maxwell theory.

The current abstract response theorem proves that every observable depending
only on relative holonomy is gauge invariant.  It intentionally does not claim
to derive the Born rule.

RQM-relative facts will be added as observer-indexed event records after the
transition-amplitude layer exists; observer indices alone would not constitute
a physical theorem.
