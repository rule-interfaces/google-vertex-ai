public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public struct SandboxEnvironmentSnapshot: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
        package let sandboxEnvironmentSnapshotId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public func sandboxEnvironmentSnapshot(_ sandboxEnvironmentSnapshotId: String) -> Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentSnapshot {
        .init(contract: contract, projectId: projectId, locationId: locationId, reasoningEngineId: reasoningEngineId, sandboxEnvironmentSnapshotId: sandboxEnvironmentSnapshotId)
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentSnapshot {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSnapshot {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironmentSnapshots.get(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentSnapshotId: self.sandboxEnvironmentSnapshotId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironmentSnapshots.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentSnapshotId: self.sandboxEnvironmentSnapshotId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Request.DeleteQuery(fields: fields)
        )
    }
}
