# Inc–RQM TRL 4 evidence profile

## Scope

The TRL claim is limited to the finite abelian lattice-gauge and relational
measurement prototype in this repository.  It is **not** a TRL claim for
quantum gravity, the Standard Model, a unified theory, or a derivation of the
Born rule.

For this research prototype, TRL 4 means that the critical mathematical
components are integrated and verified in a reproducible laboratory-style
environment:

1. analytic `U(1)` phases are represented by Mathlib's unit circle in `ℂ`;
2. the integer-angle prototype maps homomorphically into analytic `U(1)`;
3. the equal-arm complex amplitude has a checked Born intensity and fringe law;
4. AB observables, plaquette curvature, local terms, and the summed Wilson
   action are gauge invariant;
5. an explicit two-cell incidence complex has checked internal-edge
   cancellation and `∂₁∂₂ = 0`;
6. boundary-chain evaluation agrees with path holonomy;
7. a quadratic two-cell action has a checked discrete Euler–Lagrange equation;
8. an executable reference experiment reproduces the expected AB fringe at
   phase differences `0`, `π/2`, and `π` within a fixed tolerance; and
9. one command rebuilds proofs, rejects `sorry`/Lean `axiom`, and runs the
   reference experiment.

## Evidence map

| Gate | Authoritative artifact |
|---|---|
| Analytic unit-circle phase | `IncRQM/Analytic/U1.lean` |
| Complex Born response and `2 + 2 cos` form | `IncRQM/Analytic/U1.lean` |
| Wilson action and field equation | `IncRQM/Analytic/Wilson.lean` |
| Gauge-invariant RQM record | `IncRQM/Measurement/Relative.lean` |
| Explicit incidence complex and gluing | `IncRQM/Cell/Complex.lean` |
| Boundary-square-zero certificate | `IncRQM/Cell/Boundary.lean`, `Certified.lean` |
| Chain/path evaluation agreement | `IncRQM/Cell/Holonomy.lean` |
| Runtime fringe benchmark | `Main.lean` |
| Reproducible verification | `verify.sh` |
| Inc boundary adapter | `IncRQM/Inc/Adapter.lean` |
| General discrete Maxwell variation | `IncRQM/Physics/DiscreteMaxwell.lean` |

## Verification

```bash
bash verify.sh
```

The expected terminal marker is:

```text
INC_RQM_TRL4_VERIFY_PASS
```

## Remaining research risk

- The Born rule is instantiated, not derived from Inc–RQM axioms.
- The runtime experiment is a reference calculation, not hardware data.
- There is no continuum-limit or convergence theorem to Maxwell theory yet.
- Fermions, nonabelian Yang–Mills theory, gravity, and predictive deviations
  from established physics remain outside this TRL claim.
