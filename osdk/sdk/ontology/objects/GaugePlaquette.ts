import type { PropertyDef as $PropertyDef } from '@osdk/client';
import { $osdkMetadata } from '../../OntologyMetadata.js';
import type { $ExpectedClientVersion } from '../../OntologyMetadata.js';
import type { LatticeCell } from './LatticeCell.js';
import type { DiscreteMaxwellField } from './DiscreteMaxwellField.js';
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

export namespace GaugePlaquette {
  export type PropertyKeys =
    | 'canonicalTargetId'
    | 'cellId'
    | 'compositionWeight'
    | 'createdAt'
    | 'egressPermitted'
    | 'executionMode'
    | 'governanceStatus'
    | 'ontologyVerificationState'
    | 'orientation'
    | 'pathLength'
    | 'phaseValue'
    | 'plaquetteId'
    | 'repositoryAnchorId'
    | 'updatedAt'
    | 'validationDigest';

  export interface Links {
    readonly containingCell: $SingleLinkAccessor<LatticeCell>;
    readonly inducedFields: DiscreteMaxwellField.ObjectSet;
  }

  export interface Props {
    /**
     *   property status: active
     *
     *   display name: 'CanonicalTargetId'
     */
    readonly canonicalTargetId: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'CellId'
     */
    readonly cellId: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'CompositionWeight'
     */
    readonly compositionWeight: $PropType['double'] | undefined;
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
     *   display name: 'GovernanceStatus'
     */
    readonly governanceStatus: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'OntologyVerificationState'
     */
    readonly ontologyVerificationState: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'Orientation'
     */
    readonly orientation: $PropType['string'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'PathLength'
     */
    readonly pathLength: $PropType['double'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'PhaseValue'
     */
    readonly phaseValue: $PropType['integer'] | undefined;
    /**
     *   property status: active
     *
     *   display name: 'PlaquetteId'
     */
    readonly plaquetteId: $PropType['string'];
    /**
     *   property status: active
     *
     *   display name: 'RepositoryAnchorId'
     */
    readonly repositoryAnchorId: $PropType['string'] | undefined;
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

  export interface ObjectSet extends $ObjectSet<GaugePlaquette, GaugePlaquette.ObjectSet> {}

  export type OsdkInstance<
    OPTIONS extends never | '$rid' = never,
    K extends keyof GaugePlaquette.Props = keyof GaugePlaquette.Props,
  > = $Osdk.Instance<GaugePlaquette, OPTIONS, K>;

  /** @deprecated use OsdkInstance */
  export type OsdkObject<
    OPTIONS extends never | '$rid' = never,
    K extends keyof GaugePlaquette.Props = keyof GaugePlaquette.Props,
  > = OsdkInstance<OPTIONS, K>;
}

export interface GaugePlaquette extends $ObjectTypeDefinition {
  osdkMetadata: typeof $osdkMetadata;
  type: 'object';
  apiName: 'GaugePlaquette';
  primaryKeyApiName: 'plaquetteId';
  primaryKeyType: 'string';
  __DefinitionMetadata?: {
    objectSet: GaugePlaquette.ObjectSet;
    props: GaugePlaquette.Props;
    linksType: GaugePlaquette.Links;
    strictProps: GaugePlaquette.StrictProps;
    requiredProps: 'plaquetteId';
    apiName: 'GaugePlaquette';
    description: 'A plaquette on the lattice carrying gauge-field composition and integer-phase data.';
    displayName: 'Gauge Plaquette';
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
      containingCell: $ObjectMetadata.Link<LatticeCell, false>;
      inducedFields: $ObjectMetadata.Link<DiscreteMaxwellField, true>;
    };
    pluralDisplayName: '';
    primaryKeyApiName: 'plaquetteId';
    primaryKeyType: 'string';
    properties: {
      /**
       *   property status: active
       *
       *   display name: 'CanonicalTargetId'
       */
      canonicalTargetId: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'CellId'
       */
      cellId: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'CompositionWeight'
       */
      compositionWeight: $PropertyDef<'double', 'nullable', 'single'>;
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
       *   display name: 'GovernanceStatus'
       */
      governanceStatus: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'OntologyVerificationState'
       */
      ontologyVerificationState: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'Orientation'
       */
      orientation: $PropertyDef<'string', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'PathLength'
       */
      pathLength: $PropertyDef<'double', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'PhaseValue'
       */
      phaseValue: $PropertyDef<'integer', 'nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'PlaquetteId'
       */
      plaquetteId: $PropertyDef<'string', 'non-nullable', 'single'>;
      /**
       *   property status: active
       *
       *   display name: 'RepositoryAnchorId'
       */
      repositoryAnchorId: $PropertyDef<'string', 'nullable', 'single'>;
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
    rid: 'ri.GaugePlaquette';
    status: 'ACTIVE';
    titleProperty: 'plaquetteId';
    type: 'object';
    visibility: undefined;
  };
}

export const GaugePlaquette = {
  type: 'object',
  apiName: 'GaugePlaquette',
  osdkMetadata: $osdkMetadata,
  primaryKeyApiName: 'plaquetteId',
  primaryKeyType: 'string',
  internalDoNotUseMetadata: {
    rid: 'ri.GaugePlaquette',
  },
} satisfies GaugePlaquette & { internalDoNotUseMetadata: { rid: string } } as GaugePlaquette;
