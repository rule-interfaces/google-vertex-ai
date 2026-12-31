public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct PersistentResource: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let persistentResourceId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func persistentResource(_ persistentResourceId: String) -> Google.VertexAI.Path.Project.Location.PersistentResource {
        .init(contract: contract, projectId: projectId, locationId: locationId, persistentResourceId: persistentResourceId)
    }
}

extension Google.VertexAI.Path.Project.Location.PersistentResource {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PersistentResource {
        try await self.contract.projects.locations.persistentResources.get(
            projectId: self.projectId,
            locationId: self.locationId,
            persistentResourceId: self.persistentResourceId,
            GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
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
        state: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Update.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.persistentResources.update(
            projectId: self.projectId,
            locationId: self.locationId,
            persistentResourceId: self.persistentResourceId,
            GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Update(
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

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.persistentResources.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            persistentResourceId: self.persistentResourceId,
            GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.DeleteQuery(fields: fields)
        )
    }

    public func reboot(
        _ query: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.RebootQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.persistentResources.reboot(projectId: self.projectId, locationId: self.locationId, persistentResourceId: self.persistentResourceId, query, request)
    }
}
