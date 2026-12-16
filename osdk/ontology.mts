import {
  type InterfaceType,
  type ObjectType,
  OntologyEntityTypeEnum,
  defineCreateObjectAction,
  defineLink,
  defineObject,
  importOntologyEntity,
  importSharedPropertyType,
} from "@osdk/maker";

const str = () => ({ type: "string" as const });
const int = () => ({ type: "integer" as const });
const dbl = () => ({ type: "double" as const });
const bool = () => ({ type: "boolean" as const });
const ts = () => ({ type: "timestamp" as const });

const oneOf = (values: readonly string[]) => ({
  type: "oneOf" as const,
  oneOf: values.map((value) => ({
    label: value,
    value: { type: "string" as const, string: value },
  })),
});

const reqStr = () => ({ customParameterType: "string" as const, required: true });
const reqInt = () => ({ customParameterType: "integer" as const, required: true });
const reqDbl = () => ({ customParameterType: "double" as const, required: true });
const reqBool = () => ({ customParameterType: "boolean" as const, required: true });
const reqTs = () => ({ customParameterType: "timestamp" as const, required: true });
const reqChoice = (values: readonly string[]) => ({
  customParameterType: "string" as const,
  required: true,
  allowedValues: oneOf(values),
});

// Canonical SharedPropertyTypes imported from com-junkawasaki/west-manifest governance-core (zero local duplication)
export const sptValidationDigest = importSharedPropertyType({
  apiName: "validationDigest",
  packageName: "gov",
  typeHint: "string",
});
export const sptExecutionMode = importSharedPropertyType({
  apiName: "executionMode",
  packageName: "gov",
  typeHint: "string",
});
export const sptEgressPermitted = importSharedPropertyType({
  apiName: "egressPermitted",
  packageName: "gov",
  typeHint: "boolean",
});
export const sptGovernanceStatus = importSharedPropertyType({
  apiName: "governanceStatus",
  packageName: "gov",
  typeHint: "string",
});

// Canonical InterfaceType imported from west-manifest.governance-core
export const extDomainGovernedArtifact = {
  __type: OntologyEntityTypeEnum.INTERFACE_TYPE,
  apiName: "gov.DomainGovernedArtifact",
  displayMetadata: {
    displayName: "DomainGovernedArtifact",
    description: "Canonical governed artifact interface imported from west-manifest governance-core.",
  },
  status: { type: "active" as const },
  extendsInterfaces: [],
  links: [],
  propertiesV2: {
    "gov.validationDigest": { required: true, sharedPropertyType: sptValidationDigest },
    "gov.executionMode": { required: true, sharedPropertyType: sptExecutionMode },
    "gov.egressPermitted": { required: true, sharedPropertyType: sptEgressPermitted },
    "gov.governanceStatus": { required: true, sharedPropertyType: sptGovernanceStatus },
  },
  propertiesV3: {
    "gov.validationDigest": { required: true, sharedPropertyType: sptValidationDigest },
    "gov.executionMode": { required: true, sharedPropertyType: sptExecutionMode },
    "gov.egressPermitted": { required: true, sharedPropertyType: sptEgressPermitted },
    "gov.governanceStatus": { required: true, sharedPropertyType: sptGovernanceStatus },
  },
} as const;
importOntologyEntity(extDomainGovernedArtifact as unknown as Parameters<typeof importOntologyEntity>[0]);

// Canonical parent ObjectTypes imported for cross-ontology defineLink
export const extRepositoryAnchor = {
  __type: OntologyEntityTypeEnum.OBJECT_TYPE,
  apiName: "gov.RepositoryAnchor",
  displayName: "Repository Anchor",
  pluralDisplayName: "Repository Anchors",
  primaryKeyPropertyApiName: "repoId",
  titlePropertyApiName: "repoId",
  properties: [
    { apiName: "repoId", type: "string", displayName: "Repository ID" },
    { apiName: "org", type: "string", displayName: "Owned Organization" },
    { apiName: "verificationState", type: "string", displayName: "Verification State" },
  ],
} as const;
importOntologyEntity(extRepositoryAnchor as unknown as Parameters<typeof importOntologyEntity>[0]);

export const extCanonicalParent = {
  __type: OntologyEntityTypeEnum.OBJECT_TYPE,
  apiName: "oac.SekaiShushuDomain",
  displayName: "Sekai Shushu Domain",
  pluralDisplayName: "Sekai Shushu Domains",
  primaryKeyPropertyApiName: "domainId",
  titlePropertyApiName: "domainId",
  properties: [
    { apiName: "domainId", type: "string", displayName: "Canonical Parent ID" },
    { apiName: "canonicalCode", type: "string", displayName: "Canonical Code" },
  ],
} as const;
importOntologyEntity(extCanonicalParent as unknown as Parameters<typeof importOntologyEntity>[0]);

const interfaceMapping = [
  {
    implements: extDomainGovernedArtifact as unknown as InterfaceType,
    propertyMapping: [
      { interfaceProperty: "gov.validationDigest", mapsTo: "validationDigest" },
      { interfaceProperty: "gov.executionMode", mapsTo: "executionMode" },
      { interfaceProperty: "gov.egressPermitted", mapsTo: "egressPermitted" },
      { interfaceProperty: "gov.governanceStatus", mapsTo: "governanceStatus" },
    ],
  },
];

export const objLatticeCell = defineObject({
  apiName: "LatticeCell",
  displayName: "Lattice Cell",
  pluralDisplayName: "Lattice Cells",
  description: "A single cell in the finite abelian lattice-gauge grid, carrying holonomy and boundary certification data.",
  primaryKeyPropertyApiName: "cellId",
  titlePropertyApiName: "cellId",
  implementsInterfaces: interfaceMapping,
  properties: {
    cellId: str(),
    gridIndex: int(),
    holonomyValue: dbl(),
    isCertified: bool(),
    certifiedAt: ts(),
    repositoryAnchorId: str(),
    canonicalTargetId: str(),
    ontologyVerificationState: str(),
    validationDigest: { type: "string" as const, sharedPropertyType: sptValidationDigest },
    executionMode: { type: "string" as const, sharedPropertyType: sptExecutionMode },
    egressPermitted: { type: "boolean" as const, sharedPropertyType: sptEgressPermitted },
    governanceStatus: { type: "string" as const, sharedPropertyType: sptGovernanceStatus },
    createdAt: ts(),
    updatedAt: ts(),
  },
});

export const objGaugePlaquette = defineObject({
  apiName: "GaugePlaquette",
  displayName: "Gauge Plaquette",
  pluralDisplayName: "Gauge Plaquettes",
  description: "A plaquette on the lattice carrying gauge-field composition and integer-phase data.",
  primaryKeyPropertyApiName: "plaquetteId",
  titlePropertyApiName: "plaquetteId",
  implementsInterfaces: interfaceMapping,
  properties: {
    plaquetteId: str(),
    orientation: str(),
    phaseValue: int(),
    compositionWeight: dbl(),
    pathLength: dbl(),
    cellId: str(),
    repositoryAnchorId: str(),
    canonicalTargetId: str(),
    ontologyVerificationState: str(),
    validationDigest: { type: "string" as const, sharedPropertyType: sptValidationDigest },
    executionMode: { type: "string" as const, sharedPropertyType: sptExecutionMode },
    egressPermitted: { type: "boolean" as const, sharedPropertyType: sptEgressPermitted },
    governanceStatus: { type: "string" as const, sharedPropertyType: sptGovernanceStatus },
    createdAt: ts(),
    updatedAt: ts(),
  },
});

export const objDiscreteMaxwellField = defineObject({
  apiName: "DiscreteMaxwellField",
  displayName: "Discrete Maxwell Field",
  pluralDisplayName: "Discrete Maxwell Fields",
  description: "A discrete Maxwell field configuration on the lattice, encoding sourced field equations and continuum-limit behavior.",
  primaryKeyPropertyApiName: "fieldId",
  titlePropertyApiName: "fieldId",
  implementsInterfaces: interfaceMapping,
  properties: {
    fieldId: str(),
    sourceDensity: dbl(),
    boundaryMatrixRank: int(),
    continuumLimitConverged: bool(),
    lastRefinementAt: ts(),
    plaquetteId: str(),
    repositoryAnchorId: str(),
    canonicalTargetId: str(),
    ontologyVerificationState: str(),
    validationDigest: { type: "string" as const, sharedPropertyType: sptValidationDigest },
    executionMode: { type: "string" as const, sharedPropertyType: sptExecutionMode },
    egressPermitted: { type: "boolean" as const, sharedPropertyType: sptEgressPermitted },
    governanceStatus: { type: "string" as const, sharedPropertyType: sptGovernanceStatus },
    createdAt: ts(),
    updatedAt: ts(),
  },
});

export const objRefinementInvariant = defineObject({
  apiName: "RefinementInvariant",
  displayName: "Refinement Invariant",
  pluralDisplayName: "Refinement Invariants",
  description: "An invariant preserved under edge refinement, enforcing the commuting condition B_f P = B_c.",
  primaryKeyPropertyApiName: "invariantId",
  titlePropertyApiName: "invariantId",
  implementsInterfaces: interfaceMapping,
  properties: {
    invariantId: str(),
    commutingCondition: str(),
    curvaturePreserved: bool(),
    actionPreserved: bool(),
    sourceCouplingPreserved: bool(),
    fieldId: str(),
    repositoryAnchorId: str(),
    canonicalTargetId: str(),
    ontologyVerificationState: str(),
    validationDigest: { type: "string" as const, sharedPropertyType: sptValidationDigest },
    executionMode: { type: "string" as const, sharedPropertyType: sptExecutionMode },
    egressPermitted: { type: "boolean" as const, sharedPropertyType: sptEgressPermitted },
    governanceStatus: { type: "string" as const, sharedPropertyType: sptGovernanceStatus },
    createdAt: ts(),
    updatedAt: ts(),
  },
});

export const objStabilityProof = defineObject({
  apiName: "StabilityProof",
  displayName: "Stability Proof",
  pluralDisplayName: "Stability Proofs",
  description: "A Lean 4 formalized proof establishing stability of the lattice-gauge configuration under refinement.",
  primaryKeyPropertyApiName: "proofId",
  titlePropertyApiName: "proofId",
  implementsInterfaces: interfaceMapping,
  properties: {
    proofId: str(),
    theoremName: str(),
    leanModule: str(),
    verified: bool(),
    verifiedAt: ts(),
    invariantId: str(),
    repositoryAnchorId: str(),
    canonicalTargetId: str(),
    ontologyVerificationState: str(),
    validationDigest: { type: "string" as const, sharedPropertyType: sptValidationDigest },
    executionMode: { type: "string" as const, sharedPropertyType: sptExecutionMode },
    egressPermitted: { type: "boolean" as const, sharedPropertyType: sptEgressPermitted },
    governanceStatus: { type: "string" as const, sharedPropertyType: sptGovernanceStatus },
    createdAt: ts(),
    updatedAt: ts(),
  },
});

export const objGlobalErrorBound = defineObject({
  apiName: "GlobalErrorBound",
  displayName: "Global Error Bound",
  pluralDisplayName: "Global Error Bounds",
  description: "A quantified global error bound for the discrete approximation, tracking refinement convergence.",
  primaryKeyPropertyApiName: "errorBoundId",
  titlePropertyApiName: "errorBoundId",
  implementsInterfaces: interfaceMapping,
  properties: {
    errorBoundId: str(),
    epsilonValue: dbl(),
    refinementLevel: int(),
    isTight: bool(),
    lastUpdatedAt: ts(),
    fieldId: str(),
    repositoryAnchorId: str(),
    canonicalTargetId: str(),
    ontologyVerificationState: str(),
    validationDigest: { type: "string" as const, sharedPropertyType: sptValidationDigest },
    executionMode: { type: "string" as const, sharedPropertyType: sptExecutionMode },
    egressPermitted: { type: "boolean" as const, sharedPropertyType: sptEgressPermitted },
    governanceStatus: { type: "string" as const, sharedPropertyType: sptGovernanceStatus },
    createdAt: ts(),
    updatedAt: ts(),
  },
});

export const linkCellContainsPlaquette = defineLink({
  apiName: "cellContainsPlaquette",
  one: {
    object: objLatticeCell,
    metadata: {
      apiName: "plaquettes",
      displayName: "plaquettes",
      pluralDisplayName: "plaquettes",
      visibility: "NORMAL",
    },
  },
  toMany: {
    object: objGaugePlaquette,
    metadata: {
      apiName: "containingCell",
      displayName: "containingCell",
      pluralDisplayName: "containingCell",
      visibility: "NORMAL",
    },
  },
  manyForeignKeyProperty: "cellId",
});

export const linkPlaquetteInducesField = defineLink({
  apiName: "plaquetteInducesField",
  one: {
    object: objGaugePlaquette,
    metadata: {
      apiName: "inducedFields",
      displayName: "inducedFields",
      pluralDisplayName: "inducedFields",
      visibility: "NORMAL",
    },
  },
  toMany: {
    object: objDiscreteMaxwellField,
    metadata: {
      apiName: "sourcePlaquette",
      displayName: "sourcePlaquette",
      pluralDisplayName: "sourcePlaquette",
      visibility: "NORMAL",
    },
  },
  manyForeignKeyProperty: "plaquetteId",
});

export const linkFieldConstrainedByInvariant = defineLink({
  apiName: "fieldConstrainedByInvariant",
  one: {
    object: objDiscreteMaxwellField,
    metadata: {
      apiName: "constrainingInvariants",
      displayName: "constrainingInvariants",
      pluralDisplayName: "constrainingInvariants",
      visibility: "NORMAL",
    },
  },
  toMany: {
    object: objRefinementInvariant,
    metadata: {
      apiName: "constrainedField",
      displayName: "constrainedField",
      pluralDisplayName: "constrainedField",
      visibility: "NORMAL",
    },
  },
  manyForeignKeyProperty: "fieldId",
});

export const linkInvariantProvenByStability = defineLink({
  apiName: "invariantProvenByStability",
  one: {
    object: objRefinementInvariant,
    metadata: {
      apiName: "supportingProofs",
      displayName: "supportingProofs",
      pluralDisplayName: "supportingProofs",
      visibility: "NORMAL",
    },
  },
  toMany: {
    object: objStabilityProof,
    metadata: {
      apiName: "provenInvariant",
      displayName: "provenInvariant",
      pluralDisplayName: "provenInvariant",
      visibility: "NORMAL",
    },
  },
  manyForeignKeyProperty: "invariantId",
});

export const linkFieldBoundedByError = defineLink({
  apiName: "fieldBoundedByError",
  one: {
    object: objDiscreteMaxwellField,
    metadata: {
      apiName: "errorBounds",
      displayName: "errorBounds",
      pluralDisplayName: "errorBounds",
      visibility: "NORMAL",
    },
  },
  toMany: {
    object: objGlobalErrorBound,
    metadata: {
      apiName: "boundedField",
      displayName: "boundedField",
      pluralDisplayName: "boundedField",
      visibility: "NORMAL",
    },
  },
  manyForeignKeyProperty: "fieldId",
});

export const linkToRepositoryAnchor = defineLink({
  apiName: "incRqmLatticeGaugeToRepositoryAnchor",
  one: {
    object: extRepositoryAnchor as unknown as ObjectType,
    metadata: {
      apiName: "incRqmLatticeGaugeGovernedRecords",
      displayName: "incRqmLatticeGaugeGovernedRecords",
      pluralDisplayName: "incRqmLatticeGaugeGovernedRecords",
      visibility: "NORMAL",
    },
  },
  toMany: {
    object: objLatticeCell,
    metadata: {
      apiName: "repositoryAnchor",
      displayName: "repositoryAnchor",
      pluralDisplayName: "repositoryAnchor",
      visibility: "NORMAL",
    },
  },
  manyForeignKeyProperty: "repositoryAnchorId",
});

export const linkToCanonicalParent = defineLink({
  apiName: "incRqmLatticeGaugeToCanonicalParent",
  one: {
    object: extCanonicalParent as unknown as ObjectType,
    metadata: {
      apiName: "incRqmLatticeGaugeDomainItems",
      displayName: "incRqmLatticeGaugeDomainItems",
      pluralDisplayName: "incRqmLatticeGaugeDomainItems",
      visibility: "NORMAL",
    },
  },
  toMany: {
    object: objLatticeCell,
    metadata: {
      apiName: "canonicalDomain",
      displayName: "canonicalDomain",
      pluralDisplayName: "canonicalDomain",
      visibility: "NORMAL",
    },
  },
  manyForeignKeyProperty: "canonicalTargetId",
});

export const actionCertifyLatticeCell = defineCreateObjectAction({
  objectType: objLatticeCell,
  apiName: "certify-lattice-cell",
  displayName: "Certify Lattice Cell",
  description: "Marks a lattice cell as boundary-certified and records the certification timestamp.",
  status: "active",
  parameterConfiguration: {
    cellId: reqStr(),
    gridIndex: reqInt(),
    holonomyValue: reqDbl(),
    isCertified: reqBool(),
    egressPermitted: reqBool(),
    executionMode: reqChoice(["VALIDATE_ONLY", "VALIDATE_AND_EXECUTE"]),
    validationDigest: reqStr(),
    governanceStatus: reqChoice(["admitted", "passed", "recorded", "blocked"]),
    createdAt: reqTs(),
  },
});

export const actionComputePlaquettePhase = defineCreateObjectAction({
  objectType: objGaugePlaquette,
  apiName: "compute-plaquette-phase",
  displayName: "Compute Plaquette Phase",
  description: "Recomputes the integer phase value for a gauge plaquette from its composition weight and path data.",
  status: "active",
  parameterConfiguration: {
    plaquetteId: reqStr(),
    orientation: reqStr(),
    phaseValue: reqInt(),
    compositionWeight: reqDbl(),
    egressPermitted: reqBool(),
    executionMode: reqChoice(["VALIDATE_ONLY", "VALIDATE_AND_EXECUTE"]),
    validationDigest: reqStr(),
    governanceStatus: reqChoice(["admitted", "passed", "recorded", "blocked"]),
    createdAt: reqTs(),
  },
});

export const actionDeriveDiscreteMaxwell = defineCreateObjectAction({
  objectType: objDiscreteMaxwellField,
  apiName: "derive-discrete-maxwell",
  displayName: "Derive Discrete Maxwell",
  description: "Derives the sourced discrete Maxwell equation BᵀBA = J from boundary matrix data.",
  status: "active",
  parameterConfiguration: {
    fieldId: reqStr(),
    sourceDensity: reqDbl(),
    boundaryMatrixRank: reqInt(),
    continuumLimitConverged: reqBool(),
    egressPermitted: reqBool(),
    executionMode: reqChoice(["VALIDATE_ONLY", "VALIDATE_AND_EXECUTE"]),
    validationDigest: reqStr(),
    governanceStatus: reqChoice(["admitted", "passed", "recorded", "blocked"]),
    createdAt: reqTs(),
  },
});

export const actionVerifyRefinementCommuting = defineCreateObjectAction({
  objectType: objRefinementInvariant,
  apiName: "verify-refinement-commuting",
  displayName: "Verify Refinement Commuting",
  description: "Checks that the commuting condition B_f P = B_c holds and updates preservation flags.",
  status: "active",
  parameterConfiguration: {
    invariantId: reqStr(),
    commutingCondition: reqStr(),
    curvaturePreserved: reqBool(),
    actionPreserved: reqBool(),
    egressPermitted: reqBool(),
    executionMode: reqChoice(["VALIDATE_ONLY", "VALIDATE_AND_EXECUTE"]),
    validationDigest: reqStr(),
    governanceStatus: reqChoice(["admitted", "passed", "recorded", "blocked"]),
    createdAt: reqTs(),
  },
});

export const actionRecordStabilityVerification = defineCreateObjectAction({
  objectType: objStabilityProof,
  apiName: "record-stability-verification",
  displayName: "Record Stability Verification",
  description: "Records a new Lean 4 machine-verification result for a stability proof.",
  status: "active",
  parameterConfiguration: {
    proofId: reqStr(),
    theoremName: reqStr(),
    leanModule: reqStr(),
    verified: reqBool(),
    egressPermitted: reqBool(),
    executionMode: reqChoice(["VALIDATE_ONLY", "VALIDATE_AND_EXECUTE"]),
    validationDigest: reqStr(),
    governanceStatus: reqChoice(["admitted", "passed", "recorded", "blocked"]),
    createdAt: reqTs(),
  },
});

export const actionUpdateGlobalErrorBound = defineCreateObjectAction({
  objectType: objGlobalErrorBound,
  apiName: "update-global-error-bound",
  displayName: "Update Global Error Bound",
  description: "Updates the epsilon value and refinement level for the global error bound.",
  status: "active",
  parameterConfiguration: {
    errorBoundId: reqStr(),
    epsilonValue: reqDbl(),
    refinementLevel: reqInt(),
    isTight: reqBool(),
    egressPermitted: reqBool(),
    executionMode: reqChoice(["VALIDATE_ONLY", "VALIDATE_AND_EXECUTE"]),
    validationDigest: reqStr(),
    governanceStatus: reqChoice(["admitted", "passed", "recorded", "blocked"]),
    createdAt: reqTs(),
  },
});
