import type {
  ActionDefinition,
  ActionMetadata,
  ActionParam,
  ActionReturnTypeForOptions,
  ApplyActionOptions,
  ApplyBatchActionOptions,
} from '@osdk/client';
import { $osdkMetadata } from '../../OntologyMetadata.js';

export namespace computePlaquettePhase {
  // Represents the definition of the parameters for the action
  export type ParamsDefinition = {
    canonicalTargetId: {
      displayName: 'CanonicalTargetId';
      multiplicity: false;
      nullable: true;
      type: 'string';
    };
    cellId: {
      displayName: 'CellId';
      multiplicity: false;
      nullable: true;
      type: 'string';
    };
    compositionWeight: {
      displayName: 'CompositionWeight';
      multiplicity: false;
      nullable: false;
      type: 'double';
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
    governanceStatus: {
      displayName: 'GovernanceStatus';
      multiplicity: false;
      nullable: false;
      type: 'string';
    };
    ontologyVerificationState: {
      displayName: 'OntologyVerificationState';
      multiplicity: false;
      nullable: true;
      type: 'string';
    };
    orientation: {
      displayName: 'Orientation';
      multiplicity: false;
      nullable: false;
      type: 'string';
    };
    pathLength: {
      displayName: 'PathLength';
      multiplicity: false;
      nullable: true;
      type: 'double';
    };
    phaseValue: {
      displayName: 'PhaseValue';
      multiplicity: false;
      nullable: false;
      type: 'integer';
    };
    plaquetteId: {
      displayName: 'PlaquetteId';
      multiplicity: false;
      nullable: false;
      type: 'string';
    };
    repositoryAnchorId: {
      displayName: 'RepositoryAnchorId';
      multiplicity: false;
      nullable: true;
      type: 'string';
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
   * Recomputes the integer phase value for a gauge plaquette from its composition weight and path data.
   */
  export interface Params {
    readonly canonicalTargetId?: ActionParam.PrimitiveType<'string'> | null;

    readonly cellId?: ActionParam.PrimitiveType<'string'> | null;

    readonly compositionWeight: ActionParam.PrimitiveType<'double'>;

    readonly createdAt: ActionParam.PrimitiveType<'timestamp'>;

    readonly egressPermitted: ActionParam.PrimitiveType<'boolean'>;

    readonly executionMode: ActionParam.PrimitiveType<'string'>;

    readonly governanceStatus: ActionParam.PrimitiveType<'string'>;

    readonly ontologyVerificationState?: ActionParam.PrimitiveType<'string'> | null;

    readonly orientation: ActionParam.PrimitiveType<'string'>;

    readonly pathLength?: ActionParam.PrimitiveType<'double'> | null;

    readonly phaseValue: ActionParam.PrimitiveType<'integer'>;

    readonly plaquetteId: ActionParam.PrimitiveType<'string'>;

    readonly repositoryAnchorId?: ActionParam.PrimitiveType<'string'> | null;

    readonly updatedAt?: ActionParam.PrimitiveType<'timestamp'> | null;

    readonly validationDigest: ActionParam.PrimitiveType<'string'>;
  }

  // Represents a fqn of the action
  export interface Signatures {
    /**
     * Recomputes the integer phase value for a gauge plaquette from its composition weight and path data.
     */
    applyAction<OP extends ApplyActionOptions>(
      args: computePlaquettePhase.Params,
      options?: OP,
    ): Promise<ActionReturnTypeForOptions<OP>>;

    batchApplyAction<OP extends ApplyBatchActionOptions>(
      args: ReadonlyArray<computePlaquettePhase.Params>,
      options?: OP,
    ): Promise<ActionReturnTypeForOptions<OP>>;
  }
}

/**
 * Recomputes the integer phase value for a gauge plaquette from its composition weight and path data.
 *
 * **Note on null values:** _For optional parameters, explicitly providing a null value instead of undefined
 * can change the behavior of the applied action. If prefills are configured, null prevents them
 * from being applied. If a parameter modifies an object's property, null will clear the data from
 * the object, whereas undefined would not modify that property._
 * @param {ActionParam.PrimitiveType<"string">} [canonicalTargetId]
 * @param {ActionParam.PrimitiveType<"string">} [cellId]
 * @param {ActionParam.PrimitiveType<"double">} compositionWeight
 * @param {ActionParam.PrimitiveType<"timestamp">} createdAt
 * @param {ActionParam.PrimitiveType<"boolean">} egressPermitted
 * @param {ActionParam.PrimitiveType<"string">} executionMode
 * @param {ActionParam.PrimitiveType<"string">} governanceStatus
 * @param {ActionParam.PrimitiveType<"string">} [ontologyVerificationState]
 * @param {ActionParam.PrimitiveType<"string">} orientation
 * @param {ActionParam.PrimitiveType<"double">} [pathLength]
 * @param {ActionParam.PrimitiveType<"integer">} phaseValue
 * @param {ActionParam.PrimitiveType<"string">} plaquetteId
 * @param {ActionParam.PrimitiveType<"string">} [repositoryAnchorId]
 * @param {ActionParam.PrimitiveType<"timestamp">} [updatedAt]
 * @param {ActionParam.PrimitiveType<"string">} validationDigest
 */
export interface computePlaquettePhase extends ActionDefinition<computePlaquettePhase.Signatures> {
  __DefinitionMetadata?: {
    apiName: 'computePlaquettePhase';
    description: 'Recomputes the integer phase value for a gauge plaquette from its composition weight and path data.';
    displayName: 'Compute Plaquette Phase';
    modifiedEntities: {
      GaugePlaquette: {
        created: true;
        modified: false;
      };
    };
    parameters: computePlaquettePhase.ParamsDefinition;
    rid: 'ri.action.compute-plaquette-phase';
    status: 'ACTIVE';
    type: 'action';
    unsanitizedApiName: 'compute-plaquette-phase';

    signatures: computePlaquettePhase.Signatures;
  };
  apiName: 'computePlaquettePhase';
  type: 'action';
  unsanitizedApiName: 'compute-plaquette-phase';
  osdkMetadata: typeof $osdkMetadata;
}

export const computePlaquettePhase: computePlaquettePhase = {
  apiName: 'computePlaquettePhase',
  type: 'action',
  unsanitizedApiName: 'compute-plaquette-phase',
  osdkMetadata: $osdkMetadata,
};
