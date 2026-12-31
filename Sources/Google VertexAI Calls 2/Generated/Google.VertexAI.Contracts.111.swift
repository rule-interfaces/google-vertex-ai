public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public struct SandboxEnvironments: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public var sandboxEnvironments: Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironments {
        .init(contract: contract, projectId: projectId, locationId: locationId, reasoningEngineId: reasoningEngineId)
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironments {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSandboxEnvironmentsResponse {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironments.list(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        connectionInfo: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentConnectionInfo? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        latestSandboxEnvironmentSnapshot: String? = nil,
        name: String? = nil,
        owner: String? = nil,
        sandboxEnvironmentSnapshot: String? = nil,
        sandboxEnvironmentTemplate: String? = nil,
        spec: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpec? = nil,
        state: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Create.State? = nil,
        ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironments.create(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Create(
                connectionInfo: connectionInfo,
                createTime: createTime,
                displayName: displayName,
                expireTime: expireTime,
                latestSandboxEnvironmentSnapshot: latestSandboxEnvironmentSnapshot,
                name: name,
                owner: owner,
                sandboxEnvironmentSnapshot: sandboxEnvironmentSnapshot,
                sandboxEnvironmentTemplate: sandboxEnvironmentTemplate,
                spec: spec,
                state: state,
                ttl: ttl,
                updateTime: updateTime
            )
        )
    }
}
