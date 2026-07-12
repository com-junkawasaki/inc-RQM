#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

# Type-check the proof-bearing integration layers without forcing native
# code generation for the whole Mathlib dependency graph.
lake build IncidenceTheory.Simplex
lake env lean IncRQM/Analytic/U1.lean
lake env lean IncRQM/Analytic/Wilson.lean
lake env lean IncRQM/Cell/Certified.lean
lake env lean IncRQM/Inc/Adapter.lean
lake env lean IncRQM/Physics/DiscreteMaxwell.lean
lake env lean IncRQM/Physics/Refinement.lean
lake env lean IncRQM/Physics/ContinuumLimit.lean
lake env lean IncRQM/Physics/GlobalError.lean
lake env lean IncRQM/Physics/Stability.lean

# The runtime reference executable is intentionally independent of proof
# codegen; it consumes the formulas checked above as laboratory benchmarks.
lake build inc-rqm

if rg -n '\bsorry\b|^axiom\b' --glob '*.lean' IncRQM IncRQM.lean Main.lean; then
  echo "unproved declaration marker found" >&2
  exit 1
fi

output="$(lake exe inc-rqm)"
printf '%s\n' "$output"
grep -q '^REFERENCE_EXPERIMENT_PASS$' <<<"$output"

echo "INC_RQM_TRL4_VERIFY_PASS"
