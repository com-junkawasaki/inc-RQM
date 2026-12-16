import type { PropertyDef as $PropertyDef } from '@osdk/client';
import { $osdkMetadata } from '../../OntologyMetadata.js';
import type { $ExpectedClientVersion } from '../../OntologyMetadata.js';
import type { DiscreteMaxwellField } from './DiscreteMaxwellField.js';
import type { StabilityProof } from './StabilityProof.js';
import type {
  PropertyKeys as $PropertyKeys,
  ObjectTypeDefinition as $ObjectTypeDefinition,
  ObjectMetadata as $ObjectMetadata,
} from '@osdk/client';
import type {
  ObjectSet as $ObjectSet,
  Osdk as $Osdk,
  OsdkObject as $OsdkObject,
  PropertyValueWireToClient as $PropType,
  SingleLinkAccessor as $SingleLinkAccessor,
} from '@osdk/client';

export namespace RefinementInvariant {
  export type PropertyKeys =
    | 'actionPreserved'
    | 'canonicalTargetId'
    | 'commutingCondition'
    | 'createdAt'
    | 'curvaturePreserved'
    | 'egressPermitted'
    | 'executionMode'
    | 'fieldId'
    | 'governanceStatus'
    | 'invariantId'
    | 'ontologyVerificationState'
    | 'repositoryAnchorId'
    | 'sourceCouplingPreserved'
    | 'updatedAt'
    | 'validationDigest';

  export interface Links {
    readonly constrainedField: $SingleLinkAccessor<DiscreteMaxwellField>;
    readonly supportingProofs: StabilityProof.ObjectSet;
  }

  export interface Props {
    /**
     *   property status: active
     *
     *   display name: 'ActionPreserved'
     */
    readonly actionPreserved: $PropType['boolean'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'CanonicalTargetId'
     */
    readonly canonicalTargetId: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'CommutingCondition'
     */
    readonly commutingCondition: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'CreatedAt'
     */
    readonly createdAt: $PropType['timestamp'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'CurvaturePreserved'
     */
    readonly curvaturePreserved: $PropType['boolean'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'EgressPermitted'
     */
    readonly egressPermitted: $PropType['boolean'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'ExecutionMode'
     */
    readonly executionMode: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'FieldId'
     */
    readonly fieldId: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'GovernanceStatus'
     */
    readonly governanceStatus: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'InvariantId'
     */
    readonly invariantId: $PropType['string'];
    /**
     *   property status: active
     *
     *   display name: 'OntologyVerificationState'
     */
    readonly ontologyVerificationState: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'RepositoryAnchorId'
     */
    readonly repositoryAnchorId: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'SourceCouplingPreserved'
     */
    readonly sourceCouplingPreserved: $PropType['boolean'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'UpdatedAt'
     */
    readonly updatedAt: $PropType['timestamp'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'ValidationDigest'
     */
    readonly validationDigest: $PropType['string'] | undefined;
  }
  export type StrictProps = Props;

  export interface ObjectSet extends $ObjectSet<RefinementInvariant, RefinementInvariant.ObjectSet> {}

  export type OsdkInstance<
    OPTIONS extends never | '$rid' = never,
    K extends keyof RefinementInvariant.Props = keyof RefinementInvariant.Props,
  > = $Osdk.Instance<RefinementInvariant, OPTIONS, K>;

  /** @deprecated use OsdkInstance */
  export type OsdkObject<
    OPTIONS extends never | '$rid' = never,
    K extends keyof RefinementInvariant.Props = keyof RefinementInvariant.Props,
  > = OsdkInstance<OPTIONS, K>;
}

export interface RefinementInvariant extends $ObjectTypeDefinition {
  osdkMetadata: typeof $osdkMetadata;
  type: 'object';
  apiName: 'RefinementInvariant';
  primaryKeyApiName: 'invariantId';
  primaryKeyType: 'string';
  __DefinitionMetadata?: {
    objectSet: RefinementInvariant.ObjectSet;
    props: RefinementInvariant.Props;
    linksType: RefinementInvariant.Links;
    strictProps: RefinementInvariant.StrictProps;
    requiredProps: 'invariantId';
    apiName: 'RefinementInvariant';
    description: 'An invariant preserved under edge refinement, enforcing the commuting condition B_f P = B_c.';
    displayName: 'Refinement Invariant';
    icon: {
      type: 'blueprint';
      color: '#2D72D2';
      name: 'cube';
    };
    implements: [];
    interfaceMap: {
      'gov.DomainGovernedArtifact': {};
    };
    inverseInterfaceMap: {
      'gov.DomainGovernedArtifact': {};
    };
    links: {
      constrainedField: $ObjectMetadata.Link<DiscreteMaxwellField, false>;
      supportingProofs: $ObjectMetadata.Link<StabilityProof, true>;
    };
    pluralDisplayName: '';
    primaryKeyApiName: 'invariantId';
    primaryKeyType: 'string';
    properties: {
      /**
       *   property status: active
       *
       *   display name: 'ActionPreserved'
       */
      actionPreserved: $PropertyDef<'boolean', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'CanonicalTargetId'
       */
      canonicalTargetId: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'CommutingCondition'
       */
      commutingCondition: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'CreatedAt'
       */
      createdAt: $PropertyDef<'timestamp', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'CurvaturePreserved'
       */
      curvaturePreserved: $PropertyDef<'boolean', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'EgressPermitted'
       */
      egressPermitted: $PropertyDef<'boolean', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'ExecutionMode'
       */
      executionMode: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'FieldId'
       */
      fieldId: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'GovernanceStatus'
       */
      governanceStatus: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'InvariantId'
       */
      invariantId: $PropertyDef<'string', 'non-nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'OntologyVerificationState'
       */
      ontologyVerificationState: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'RepositoryAnchorId'
       */
      repositoryAnchorId: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'SourceCouplingPreserved'
       */
      sourceCouplingPreserved: $PropertyDef<'boolean', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'UpdatedAt'
       */
      updatedAt: $PropertyDef<'timestamp', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'ValidationDigest'
       */
      validationDigest: $PropertyDef<'string', 'nullable', 'single'>;
    };
    rid: 'ri.RefinementInvariant';
    status: 'ACTIVE';
    titleProperty: 'invariantId';
    type: 'object';
    visibility: undefined;
  };
}

export const RefinementInvariant = {
  type: 'object',
  apiName: 'RefinementInvariant',
  osdkMetadata: $osdkMetadata,
  primaryKeyApiName: 'invariantId',
  primaryKeyType: 'string',
  internalDoNotUseMetadata: {
    rid: 'ri.RefinementInvariant',
  },
} satisfies RefinementInvariant & { internalDoNotUseMetadata: { rid: string } } as RefinementInvariant;
