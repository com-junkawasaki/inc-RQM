export const REPO_FULL_NAME = "com-junkawasaki/inc-RQM" as const;
export const ONTOLOGY_RID = "ri.ontology.main.ontology.com-junkawasaki-inc-rqm-v1" as const;
export const ONTOLOGY_NAMESPACE = "com.junkawasaki.incrqmlatticegauge" as const;
export const ONTOLOGY_API_NAME = "comJunkawasakiIncRqm" as const;
export const ONTOLOGY_DISPLAY_NAME = "Inc–RQM Lattice Gauge Ontology" as const;
export const ONTOLOGY_SUMMARY = "Formal ontology for the Inc–RQM research program covering finite abelian lattice-gauge cells, gauge plaquettes, discrete Maxwell dynamics, and refinement invariants verified in Lean 4." as const;
export const INTERFACE_API_NAME = "gov.DomainGovernedArtifact" as const;
export const CROSS_ONTOLOGY_MODE = true as const;
export const ONTOLOGY_VERIFICATION_STATE = "hypothesis" as const;
export const CANONICAL_PARENT_OBJECT = "oac.SekaiShushuDomain" as const;
export const CANONICAL_PARENT_INTERFACE = "gov.DomainGovernedArtifact" as const;
export const IMPORTED_ONTOLOGY_REFS = ["west-manifest.governance-core (gov.DomainGovernedArtifact, gov.RepositoryAnchor)","itonami.oac.keisan.shushu (oac.SekaiShushuDomain)"] as const;
export const CROSS_ONTOLOGY_LINKS = [
  {
    "apiName": "incRqmLatticeGaugeToRepositoryAnchor",
    "fromObject": "LatticeCell",
    "targetObject": "gov.RepositoryAnchor",
    "targetOntology": "west-manifest.governance-core",
    "foreignKey": "repositoryAnchorId"
  },
  {
    "apiName": "incRqmLatticeGaugeToCanonicalParent",
    "fromObject": "LatticeCell",
    "targetObject": "oac.SekaiShushuDomain",
    "targetOntology": "itonami.oac.keisan.shushu",
    "foreignKey": "canonicalTargetId"
  }
] as const;
export const MD_DOCS_INDEXED = 4 as const;
export const SDK_PACKAGE_NAME = "@itonami/inc-rqm-lattice-gauge-osdk/1" as const;
export const GREEN_CROSS_ADR = "ADR-2608130100" as const;
export const CREDENTIAL_CARDS_ADR = "ADR-0093" as const;
export const RESERVED_YATAVERSE_PORT = 8788 as const;

export const EXECUTION_MODES = ["VALIDATE_ONLY", "VALIDATE_AND_EXECUTE"] as const;
export type ExecutionMode = (typeof EXECUTION_MODES)[number];

export const GOVERNANCE_STATUSES = ["admitted", "passed", "recorded", "blocked"] as const;
export type GovernanceStatus = (typeof GOVERNANCE_STATUSES)[number];

export const OBJECT_TYPE_PRIMARY_KEYS = {
  "LatticeCell": "cellId",
  "GaugePlaquette": "plaquetteId",
  "DiscreteMaxwellField": "fieldId",
  "RefinementInvariant": "invariantId",
  "StabilityProof": "proofId",
  "GlobalErrorBound": "errorBoundId"
} as const;
export const ACTION_BINDINGS = {
  "certify-lattice-cell": {
    "objectType": "LatticeCell",
    "primaryKey": "cellId"
  },
  "compute-plaquette-phase": {
    "objectType": "GaugePlaquette",
    "primaryKey": "plaquetteId"
  },
  "derive-discrete-maxwell": {
    "objectType": "DiscreteMaxwellField",
    "primaryKey": "fieldId"
  },
  "verify-refinement-commuting": {
    "objectType": "RefinementInvariant",
    "primaryKey": "invariantId"
  },
  "record-stability-verification": {
    "objectType": "StabilityProof",
    "primaryKey": "proofId"
  },
  "update-global-error-bound": {
    "objectType": "GlobalErrorBound",
    "primaryKey": "errorBoundId"
  }
} as const;
export type ActionApiName = keyof typeof ACTION_BINDINGS;
