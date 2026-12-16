import type {
  ActionDefinition,
  ActionMetadata,
  ActionParam,
  ActionReturnTypeForOptions,
  ApplyActionOptions,
  ApplyBatchActionOptions,
} from '@osdk/client';
import { $osdkMetadata } from '../../OntologyMetadata.js';

export namespace deriveDiscreteMaxwell {
  // Represents the definition of the parameters for the action
  export type ParamsDefinition = {
    boundaryMatrixRank: {
      displayName: 'BoundaryMatrixRank';
      multiplicity: false;
      nullable: false;
      type: 'integer';
    };
    canonicalTargetId: {
      displayName: 'CanonicalTargetId';
      multiplicity: false;
      nullable: true;
      type: 'string';
    };
    continuumLimitConverged: {
      displayName: 'ContinuumLimitConverged';
      multiplicity: false;
      nullable: false;
      type: 'boolean';
    };
    createdAt: {
      displayName: 'CreatedAt';
      multiplicity: false;
      nullable: false;
      type: 'timestamp';
    };
    egressPermitted: {
      displayName: 'EgressPermitted';
      multiplicity: false;
      nullable: false;
      type: 'boolean';
    };
    executionMode: {
      displayName: 'ExecutionMode';
      multiplicity: false;
      nullable: false;
      type: 'string';
    };
    fieldId: {
      displayName: 'FieldId';
      multiplicity: false;
      nullable: false;
      type: 'string';
    };
    governanceStatus: {
      displayName: 'GovernanceStatus';
      multiplicity: false;
      nullable: false;
      type: 'string';
    };
    lastRefinementAt: {
      displayName: 'LastRefinementAt';
      multiplicity: false;
      nullable: true;
      type: 'timestamp';
    };
    ontologyVerificationState: {
      displayName: 'OntologyVerificationState';
      multiplicity: false;
      nullable: true;
      type: 'string';
    };
    plaquetteId: {
      displayName: 'PlaquetteId';
      multiplicity: false;
      nullable: true;
      type: 'string';
    };
    repositoryAnchorId: {
      displayName: 'RepositoryAnchorId';
      multiplicity: false;
      nullable: true;
      type: 'string';
    };
    sourceDensity: {
      displayName: 'SourceDensity';
      multiplicity: false;
      nullable: false;
      type: 'double';
    };
    updatedAt: {
      displayName: 'UpdatedAt';
      multiplicity: false;
      nullable: true;
      type: 'timestamp';
    };
    validationDigest: {
      displayName: 'ValidationDigest';
      multiplicity: false;
      nullable: false;
      type: 'string';
    };
  };

  /**
   * Derives the sourced discrete Maxwell equation BᵀBA = J from boundary matrix data.
   */
  export interface Params {
    readonly boundaryMatrixRank: ActionParam.PrimitiveType<'integer'>;

    readonly canonicalTargetId?: ActionParam.PrimitiveType<'string'> | null;

    readonly continuumLimitConverged: ActionParam.PrimitiveType<'boolean'>;

    readonly createdAt: ActionParam.PrimitiveType<'timestamp'>;

    readonly egressPermitted: ActionParam.PrimitiveType<'boolean'>;

    readonly executionMode: ActionParam.PrimitiveType<'string'>;

    readonly fieldId: ActionParam.PrimitiveType<'string'>;

    readonly governanceStatus: ActionParam.PrimitiveType<'string'>;

    readonly lastRefinementAt?: ActionParam.PrimitiveType<'timestamp'> | null;

    readonly ontologyVerificationState?: ActionParam.PrimitiveType<'string'> | null;

    readonly plaquetteId?: ActionParam.PrimitiveType<'string'> | null;

    readonly repositoryAnchorId?: ActionParam.PrimitiveType<'string'> | null;

    readonly sourceDensity: ActionParam.PrimitiveType<'double'>;

    readonly updatedAt?: ActionParam.PrimitiveType<'timestamp'> | null;

    readonly validationDigest: ActionParam.PrimitiveType<'string'>;
  }

  // Represents a fqn of the action
  export interface Signatures {
    /**
     * Derives the sourced discrete Maxwell equation BᵀBA = J from boundary matrix data.
     */
    applyAction<OP extends ApplyActionOptions>(
      args: deriveDiscreteMaxwell.Params,
      options?: OP,
    ): Promise<ActionReturnTypeForOptions<OP>>;

    batchApplyAction<OP extends ApplyBatchActionOptions>(
      args: ReadonlyArray<deriveDiscreteMaxwell.Params>,
      options?: OP,
    ): Promise<ActionReturnTypeForOptions<OP>>;
  }
}

/**
 * Derives the sourced discrete Maxwell equation BᵀBA = J from boundary matrix data.
 *
 * **Note on null values:** _For optional parameters, explicitly providing a null value instead of undefined
 * can change the behavior of the applied action. If prefills are configured, null prevents them
 * from being applied. If a parameter modifies an object's property, null will clear the data from
 * the object, whereas undefined would not modify that property._
 * @param {ActionParam.PrimitiveType<"integer">} boundaryMatrixRank
 * @param {ActionParam.PrimitiveType<"string">} [canonicalTargetId]
 * @param {ActionParam.PrimitiveType<"boolean">} continuumLimitConverged
 * @param {ActionParam.PrimitiveType<"timestamp">} createdAt
 * @param {ActionParam.PrimitiveType<"boolean">} egressPermitted
 * @param {ActionParam.PrimitiveType<"string">} executionMode
 * @param {ActionParam.PrimitiveType<"string">} fieldId
 * @param {ActionParam.PrimitiveType<"string">} governanceStatus
 * @param {ActionParam.PrimitiveType<"timestamp">} [lastRefinementAt]
 * @param {ActionParam.PrimitiveType<"string">} [ontologyVerificationState]
 * @param {ActionParam.PrimitiveType<"string">} [plaquetteId]
 * @param {ActionParam.PrimitiveType<"string">} [repositoryAnchorId]
 * @param {ActionParam.PrimitiveType<"double">} sourceDensity
 * @param {ActionParam.PrimitiveType<"timestamp">} [updatedAt]
 * @param {ActionParam.PrimitiveType<"string">} validationDigest
 */
export interface deriveDiscreteMaxwell extends ActionDefinition<deriveDiscreteMaxwell.Signatures> {
  __DefinitionMetadata?: {
    apiName: 'deriveDiscreteMaxwell';
    description: 'Derives the sourced discrete Maxwell equation BᵀBA = J from boundary matrix data.';
    displayName: 'Derive Discrete Maxwell';
    modifiedEntities: {
      DiscreteMaxwellField: {
        created: true;
        modified: false;
      };
    };
    parameters: deriveDiscreteMaxwell.ParamsDefinition;
    rid: 'ri.action.derive-discrete-maxwell';
    status: 'ACTIVE';
    type: 'action';
    unsanitizedApiName: 'derive-discrete-maxwell';

    signatures: deriveDiscreteMaxwell.Signatures;
  };
  apiName: 'deriveDiscreteMaxwell';
  type: 'action';
  unsanitizedApiName: 'derive-discrete-maxwell';
  osdkMetadata: typeof $osdkMetadata;
}

export const deriveDiscreteMaxwell: deriveDiscreteMaxwell = {
  apiName: 'deriveDiscreteMaxwell',
  type: 'action',
  unsanitizedApiName: 'derive-discrete-maxwell',
  osdkMetadata: $osdkMetadata,
};
