public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct IndexEndpoint: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let indexEndpointId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func indexEndpoint(_ indexEndpointId: String) -> Google.VertexAI.Path.Project.Location.IndexEndpoint {
        .init(contract: contract, projectId: projectId, locationId: locationId, indexEndpointId: indexEndpointId)
    }
}

extension Google.VertexAI.Path.Project.Location.IndexEndpoint {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1IndexEndpoint {
        try await self.contract.projects.locations.indexEndpoints.get(
            projectId: self.projectId,
            locationId: self.locationId,
            indexEndpointId: self.indexEndpointId,
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deployedIndexes: [Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex]? = nil,
        description: String? = nil,
        displayName: String? = nil,
        enablePrivateServiceConnect: Bool? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        network: String? = nil,
        privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig? = nil,
        publicEndpointDomainName: String? = nil,
        publicEndpointEnabled: Bool? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1IndexEndpoint {
        try await self.contract.projects.locations.indexEndpoints.update(
            projectId: self.projectId,
            locationId: self.locationId,
            indexEndpointId: self.indexEndpointId,
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.Update(
                createTime: createTime,
                deployedIndexes: deployedIndexes,
                description: description,
                displayName: displayName,
                enablePrivateServiceConnect: enablePrivateServiceConnect,
                encryptionSpec: encryptionSpec,
                etag: etag,
                labels: labels,
                name: name,
                network: network,
                privateServiceConnectConfig: privateServiceConnectConfig,
                publicEndpointDomainName: publicEndpointDomainName,
                publicEndpointEnabled: publicEndpointEnabled,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                updateTime: updateTime
            )
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.indexEndpoints.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            indexEndpointId: self.indexEndpointId,
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.DeleteQuery(fields: fields)
        )
    }

    public func deployIndex(
        deployedIndex: Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.indexEndpoints.deployIndex(
            projectId: self.projectId,
            locationId: self.locationId,
            indexEndpointId: self.indexEndpointId,
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.DeployIndexQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.DeployIndex(deployedIndex: deployedIndex)
        )
    }

    public func findNeighbors(
        fields: String? = nil,
        deployedIndexId: String? = nil,
        queries: [Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsRequestQuery]? = nil,
        returnFullDatapoint: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsResponse {
        try await self.contract.projects.locations.indexEndpoints.findNeighbors(
            projectId: self.projectId,
            locationId: self.locationId,
            indexEndpointId: self.indexEndpointId,
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.FindNeighborsQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.FindNeighbors(deployedIndexId: deployedIndexId, queries: queries, returnFullDatapoint: returnFullDatapoint)
        )
    }

    public func mutateDeployedIndex(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        automaticResources: Google.VertexAI.GoogleCloudAiplatformV1AutomaticResources? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1DedicatedResources? = nil,
        deployedIndexAuthConfig: Google.VertexAI.GoogleCloudAiplatformV1DeployedIndexAuthConfig? = nil,
        deploymentGroup: String? = nil,
        deploymentTier: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.MutateDeployedIndex.DeploymentTier? = nil,
        displayName: String? = nil,
        enableAccessLogging: Bool? = nil,
        enableDatapointUpsertLogging: Bool? = nil,
        id: String? = nil,
        index: String? = nil,
        indexSyncTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        privateEndpoints: Google.VertexAI.GoogleCloudAiplatformV1IndexPrivateEndpoints? = nil,
        pscAutomationConfigs: [Google.VertexAI.GoogleCloudAiplatformV1PSCAutomationConfig]? = nil,
        reservedIpRanges: [String]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.indexEndpoints.mutateDeployedIndex(
            projectId: self.projectId,
            locationId: self.locationId,
            indexEndpointId: self.indexEndpointId,
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.MutateDeployedIndexQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.MutateDeployedIndex(
                automaticResources: automaticResources,
                createTime: createTime,
                dedicatedResources: dedicatedResources,
                deployedIndexAuthConfig: deployedIndexAuthConfig,
                deploymentGroup: deploymentGroup,
                deploymentTier: deploymentTier,
                displayName: displayName,
                enableAccessLogging: enableAccessLogging,
                enableDatapointUpsertLogging: enableDatapointUpsertLogging,
                id: id,
                index: index,
                indexSyncTime: indexSyncTime,
                privateEndpoints: privateEndpoints,
                pscAutomationConfigs: pscAutomationConfigs,
                reservedIpRanges: reservedIpRanges
            )
        )
    }

    public func readIndexDatapoints(
        fields: String? = nil,
        deployedIndexId: String? = nil,
        ids: [String]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReadIndexDatapointsResponse {
        try await self.contract.projects.locations.indexEndpoints.readIndexDatapoints(
            projectId: self.projectId,
            locationId: self.locationId,
            indexEndpointId: self.indexEndpointId,
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.ReadIndexDatapointsQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.ReadIndexDatapoints(deployedIndexId: deployedIndexId, ids: ids)
        )
    }

    public func undeployIndex(deployedIndexId: String, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.indexEndpoints.undeployIndex(
            projectId: self.projectId,
            locationId: self.locationId,
            indexEndpointId: self.indexEndpointId,
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.UndeployIndexQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.UndeployIndex(deployedIndexId: deployedIndexId)
        )
    }
}
