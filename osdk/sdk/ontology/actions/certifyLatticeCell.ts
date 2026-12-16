import type {
  ActionDefinition,
  ActionMetadata,
  ActionParam,
  ActionReturnTypeForOptions,
  ApplyActionOptions,
  ApplyBatchActionOptions,
} from '@osdk/client';
import { $osdkMetadata } from '../../OntologyMetadata.js';

export namespace certifyLatticeCell {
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
      nullable: false;
      type: 'string';
    };
    certifiedAt: {
      displayName: 'CertifiedAt';
      multiplicity: false;
      nullable: true;
      type: 'timestamp';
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
    gridIndex: {
      displayName: 'GridIndex';
      multiplicity: false;
      nullable: false;
      type: 'integer';
    };
    holonomyValue: {
      displayName: 'HolonomyValue';
      multiplicity: false;
      nullable: false;
      type: 'double';
    };
    isCertified: {
      displayName: 'IsCertified';
      multiplicity: false;
      nullable: false;
      type: 'boolean';
    };
    ontologyVerificationState: {
      displayName: 'OntologyVerificationState';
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
   * Marks a lattice cell as boundary-certified and records the certification timestamp.
   */
  export interface Params {
    readonly canonicalTargetId?: ActionParam.PrimitiveType<'string'> | null;

    readonly cellId: ActionParam.PrimitiveType<'string'>;

    readonly certifiedAt?: ActionParam.PrimitiveType<'timestamp'> | null;

    readonly createdAt: ActionParam.PrimitiveType<'timestamp'>;

    readonly egressPermitted: ActionParam.PrimitiveType<'boolean'>;

    readonly executionMode: ActionParam.PrimitiveType<'string'>;

    readonly governanceStatus: ActionParam.PrimitiveType<'string'>;

    readonly gridIndex: ActionParam.PrimitiveType<'integer'>;

    readonly holonomyValue: ActionParam.PrimitiveType<'double'>;

    readonly isCertified: ActionParam.PrimitiveType<'boolean'>;

    readonly ontologyVerificationState?: ActionParam.PrimitiveType<'string'> | null;

    readonly repositoryAnchorId?: ActionParam.PrimitiveType<'string'> | null;

    readonly updatedAt?: ActionParam.PrimitiveType<'timestamp'> | null;

    readonly validationDigest: ActionParam.PrimitiveType<'string'>;
  }

  // Represents a fqn of the action
  export interface Signatures {
    /**
     * Marks a lattice cell as boundary-certified and records the certification timestamp.
     */
    applyAction<OP extends ApplyActionOptions>(
      args: certifyLatticeCell.Params,
      options?: OP,
    ): Promise<ActionReturnTypeForOptions<OP>>;

    batchApplyAction<OP extends ApplyBatchActionOptions>(
      args: ReadonlyArray<certifyLatticeCell.Params>,
      options?: OP,
    ): Promise<ActionReturnTypeForOptions<OP>>;
  }
}

/**
 * Marks a lattice cell as boundary-certified and records the certification timestamp.
 *
 * **Note on null values:** _For optional parameters, explicitly providing a null value instead of undefined
 * can change the behavior of the applied action. If prefills are configured, null prevents them
 * from being applied. If a parameter modifies an object's property, null will clear the data from
 * the object, whereas undefined would not modify that property._
 * @param {ActionParam.PrimitiveType<"string">} [canonicalTargetId]
 * @param {ActionParam.PrimitiveType<"string">} cellId
 * @param {ActionParam.PrimitiveType<"timestamp">} [certifiedAt]
 * @param {ActionParam.PrimitiveType<"timestamp">} createdAt
 * @param {ActionParam.PrimitiveType<"boolean">} egressPermitted
 * @param {ActionParam.PrimitiveType<"string">} executionMode
 * @param {ActionParam.PrimitiveType<"string">} governanceStatus
 * @param {ActionParam.PrimitiveType<"integer">} gridIndex
 * @param {ActionParam.PrimitiveType<"double">} holonomyValue
 * @param {ActionParam.PrimitiveType<"boolean">} isCertified
 * @param {ActionParam.PrimitiveType<"string">} [ontologyVerificationState]
 * @param {ActionParam.PrimitiveType<"string">} [repositoryAnchorId]
 * @param {ActionParam.PrimitiveType<"timestamp">} [updatedAt]
 * @param {ActionParam.PrimitiveType<"string">} validationDigest
 */
export interface certifyLatticeCell extends ActionDefinition<certifyLatticeCell.Signatures> {
  __DefinitionMetadata?: {
    apiName: 'certifyLatticeCell';
    description: 'Marks a lattice cell as boundary-certified and records the certification timestamp.';
    displayName: 'Certify Lattice Cell';
    modifiedEntities: {
      LatticeCell: {
        created: true;
        modified: false;
      };
    };
    parameters: certifyLatticeCell.ParamsDefinition;
    rid: 'ri.action.certify-lattice-cell';
    status: 'ACTIVE';
    type: 'action';
    unsanitizedApiName: 'certify-lattice-cell';

    signatures: certifyLatticeCell.Signatures;
  };
  apiName: 'certifyLatticeCell';
  type: 'action';
  unsanitizedApiName: 'certify-lattice-cell';
  osdkMetadata: typeof $osdkMetadata;
}

export const certifyLatticeCell: certifyLatticeCell = {
  apiName: 'certifyLatticeCell',
  type: 'action',
  unsanitizedApiName: 'certify-lattice-cell',
  osdkMetadata: $osdkMetadata,
};
