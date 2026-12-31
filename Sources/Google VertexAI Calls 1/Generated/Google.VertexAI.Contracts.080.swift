public import Coder
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct PersistentResources: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var persistentResources: Google.VertexAI.Path.Project.Location.PersistentResources { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.PersistentResources {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListPersistentResourcesResponse {
        try await self.contract.projects.locations.persistentResources.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        persistentResourceId: String? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        network: String? = nil,
        pscInterfaceConfig: Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig? = nil,
        reservedIpRanges: [String]? = nil,
        resourcePools: [Google.VertexAI.GoogleCloudAiplatformV1ResourcePool]? = nil,
        resourceRuntime: Google.VertexAI.GoogleCloudAiplatformV1ResourceRuntime? = nil,
        resourceRuntimeSpec: Google.VertexAI.GoogleCloudAiplatformV1ResourceRuntimeSpec? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        state: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Create.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.persistentResources.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.CreateQuery(persistentResourceId: persistentResourceId, fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Create(
                createTime: createTime,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                error: error,
                labels: labels,
                name: name,
                network: network,
                pscInterfaceConfig: pscInterfaceConfig,
                reservedIpRanges: reservedIpRanges,
                resourcePools: resourcePools,
                resourceRuntime: resourceRuntime,
                resourceRuntimeSpec: resourceRuntimeSpec,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                startTime: startTime,
                state: state,
                updateTime: updateTime
            )
        )
    }
}
