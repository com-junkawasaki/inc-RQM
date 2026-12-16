import type { PropertyDef as $PropertyDef } from '@osdk/client';
import { $osdkMetadata } from '../../OntologyMetadata.js';
import type { $ExpectedClientVersion } from '../../OntologyMetadata.js';
import type { GaugePlaquette } from './GaugePlaquette.js';
import type { RefinementInvariant } from './RefinementInvariant.js';
import type { GlobalErrorBound } from './GlobalErrorBound.js';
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

export namespace DiscreteMaxwellField {
  export type PropertyKeys =
    | 'boundaryMatrixRank'
    | 'canonicalTargetId'
    | 'continuumLimitConverged'
    | 'createdAt'
    | 'egressPermitted'
    | 'executionMode'
    | 'fieldId'
    | 'governanceStatus'
    | 'lastRefinementAt'
    | 'ontologyVerificationState'
    | 'plaquetteId'
    | 'repositoryAnchorId'
    | 'sourceDensity'
    | 'updatedAt'
    | 'validationDigest';

  export interface Links {
    readonly constrainingInvariants: RefinementInvariant.ObjectSet;
    readonly errorBounds: GlobalErrorBound.ObjectSet;
    readonly sourcePlaquette: $SingleLinkAccessor<GaugePlaquette>;
  }

  export interface Props {
    /**
     *   property status: active
     *
     *   display name: 'BoundaryMatrixRank'
     */
    readonly boundaryMatrixRank: $PropType['integer'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'CanonicalTargetId'
     */
    readonly canonicalTargetId: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'ContinuumLimitConverged'
     */
    readonly continuumLimitConverged: $PropType['boolean'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'CreatedAt'
     */
    readonly createdAt: $PropType['timestamp'] | undefined;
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
    readonly fieldId: $PropType['string'];
    /**
     *   property status: active
     *
     *   display name: 'GovernanceStatus'
     */
    readonly governanceStatus: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'LastRefinementAt'
     */
    readonly lastRefinementAt: $PropType['timestamp'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'OntologyVerificationState'
     */
    readonly ontologyVerificationState: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'PlaquetteId'
     */
    readonly plaquetteId: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'RepositoryAnchorId'
     */
    readonly repositoryAnchorId: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'SourceDensity'
     */
    readonly sourceDensity: $PropType['double'] | undefined;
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

  export interface ObjectSet extends $ObjectSet<DiscreteMaxwellField, DiscreteMaxwellField.ObjectSet> {}

  export type OsdkInstance<
    OPTIONS extends never | '$rid' = never,
    K extends keyof DiscreteMaxwellField.Props = keyof DiscreteMaxwellField.Props,
  > = $Osdk.Instance<DiscreteMaxwellField, OPTIONS, K>;

  /** @deprecated use OsdkInstance */
  export type OsdkObject<
    OPTIONS extends never | '$rid' = never,
    K extends keyof DiscreteMaxwellField.Props = keyof DiscreteMaxwellField.Props,
  > = OsdkInstance<OPTIONS, K>;
}

export interface DiscreteMaxwellField extends $ObjectTypeDefinition {
  osdkMetadata: typeof $osdkMetadata;
  type: 'object';
  apiName: 'DiscreteMaxwellField';
  primaryKeyApiName: 'fieldId';
  primaryKeyType: 'string';
  __DefinitionMetadata?: {
    objectSet: DiscreteMaxwellField.ObjectSet;
    props: DiscreteMaxwellField.Props;
    linksType: DiscreteMaxwellField.Links;
    strictProps: DiscreteMaxwellField.StrictProps;
    requiredProps: 'fieldId';
    apiName: 'DiscreteMaxwellField';
    description: 'A discrete Maxwell field configuration on the lattice, encoding sourced field equations and continuum-limit behavior.';
    displayName: 'Discrete Maxwell Field';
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
      constrainingInvariants: $ObjectMetadata.Link<RefinementInvariant, true>;
      errorBounds: $ObjectMetadata.Link<GlobalErrorBound, true>;
      sourcePlaquette: $ObjectMetadata.Link<GaugePlaquette, false>;
    };
    pluralDisplayName: '';
    primaryKeyApiName: 'fieldId';
    primaryKeyType: 'string';
    properties: {
      /**
       *   property status: active
       *
       *   display name: 'BoundaryMatrixRank'
       */
      boundaryMatrixRank: $PropertyDef<'integer', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'CanonicalTargetId'
       */
      canonicalTargetId: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'ContinuumLimitConverged'
       */
      continuumLimitConverged: $PropertyDef<'boolean', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'CreatedAt'
       */
      createdAt: $PropertyDef<'timestamp', 'nullable', 'single'>;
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
      fieldId: $PropertyDef<'string', 'non-nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'GovernanceStatus'
       */
      governanceStatus: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'LastRefinementAt'
       */
      lastRefinementAt: $PropertyDef<'timestamp', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'OntologyVerificationState'
       */
      ontologyVerificationState: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'PlaquetteId'
       */
      plaquetteId: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'RepositoryAnchorId'
       */
      repositoryAnchorId: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'SourceDensity'
       */
      sourceDensity: $PropertyDef<'double', 'nullable', 'single'>;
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
    rid: 'ri.DiscreteMaxwellField';
    status: 'ACTIVE';
    titleProperty: 'fieldId';
    type: 'object';
    visibility: undefined;
  };
}

export const DiscreteMaxwellField = {
  type: 'object',
  apiName: 'DiscreteMaxwellField',
  osdkMetadata: $osdkMetadata,
  primaryKeyApiName: 'fieldId',
  primaryKeyType: 'string',
  internalDoNotUseMetadata: {
    rid: 'ri.DiscreteMaxwellField',
  },
} satisfies DiscreteMaxwellField & { internalDoNotUseMetadata: { rid: string } } as DiscreteMaxwellField;
