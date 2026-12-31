public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public struct SandboxEnvironment: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
        package let sandboxEnvironmentId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public func sandboxEnvironment(_ sandboxEnvironmentId: String) -> Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironment {
        .init(contract: contract, projectId: projectId, locationId: locationId, reasoningEngineId: reasoningEngineId, sandboxEnvironmentId: sandboxEnvironmentId)
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironment {
    public func authorizeAccess(
        _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.AuthorizeAccessQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironments.authorizeAccess(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentId: self.sandboxEnvironmentId,
            query,
            request
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironment {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironments.get(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentId: self.sandboxEnvironmentId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironments.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentId: self.sandboxEnvironmentId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.DeleteQuery(fields: fields)
        )
    }

    public func execute(
        inputs: [Google.VertexAI.GoogleCloudAiplatformV1Chunk],
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ExecuteSandboxEnvironmentResponse {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironments.execute(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentId: self.sandboxEnvironmentId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.ExecuteQuery(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Execute(inputs: inputs)
        )
    }

    public func pause(
        _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.PauseQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironments.pause(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentId: self.sandboxEnvironmentId,
            query,
            request
        )
    }

    public func resume(
        _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.ResumeQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironments.resume(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentId: self.sandboxEnvironmentId,
            query,
            request
        )
    }

    public func snapshot(
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        owner: String? = nil,
        parentSnapshot: String? = nil,
        postSnapshotAction: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Snapshot.PostSnapshotAction? = nil,
        sizeBytes: Coder::Coder.Text<Int64>? = nil,
        sourceSandboxEnvironment: String? = nil,
        ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironments.snapshot(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentId: self.sandboxEnvironmentId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.SnapshotQuery(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Snapshot(
                createTime: createTime,
                displayName: displayName,
                expireTime: expireTime,
                name: name,
                owner: owner,
                parentSnapshot: parentSnapshot,
                postSnapshotAction: postSnapshotAction,
                sizeBytes: sizeBytes,
                sourceSandboxEnvironment: sourceSandboxEnvironment,
                ttl: ttl,
                updateTime: updateTime
            )
        )
    }
}
