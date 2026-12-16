<!-- Auto-generated from osdk/ontology.mts + osdk/ontology.oac.kotoba. Do not hand-edit. -->
# com-junkawasaki/inc-RQM — Palantir OSDK & Kotoba OaC

- **Ontology RID**: `ri.ontology.main.ontology.com-junkawasaki-inc-rqm-v1`
- **Display Name**: Inc–RQM Lattice Gauge Ontology
- **Verification State**: `hypothesis`
- **Canonical Interface**: `gov.DomainGovernedArtifact` (zero local interface duplication)
- **Canonical Parent Target**: `oac.SekaiShushuDomain`
- **Cross-Ontology Links (2)**: `incRqmLatticeGaugeToRepositoryAnchor` -> `gov.RepositoryAnchor`, `incRqmLatticeGaugeToCanonicalParent` -> `oac.SekaiShushuDomain`
- **Indexed Markdown Artifacts**: 4 (`osdk/docs-manifest.oac.kotoba`)

## Local ObjectTypes (6)
- `LatticeCell` (PK: `cellId`) — A single cell in the finite abelian lattice-gauge grid, carrying holonomy and boundary certification data.
- `GaugePlaquette` (PK: `plaquetteId`) — A plaquette on the lattice carrying gauge-field composition and integer-phase data.
- `DiscreteMaxwellField` (PK: `fieldId`) — A discrete Maxwell field configuration on the lattice, encoding sourced field equations and continuum-limit behavior.
- `RefinementInvariant` (PK: `invariantId`) — An invariant preserved under edge refinement, enforcing the commuting condition B_f P = B_c.
- `StabilityProof` (PK: `proofId`) — A Lean 4 formalized proof establishing stability of the lattice-gauge configuration under refinement.
- `GlobalErrorBound` (PK: `errorBoundId`) — A quantified global error bound for the discrete approximation, tracking refinement convergence.
