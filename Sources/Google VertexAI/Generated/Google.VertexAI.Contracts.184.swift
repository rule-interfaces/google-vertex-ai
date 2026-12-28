public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.ReasoningEngine {
    public struct SandboxEnvironmentSnapshot: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
        package let sandboxEnvironmentSnapshotId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine {
    public func sandboxEnvironmentSnapshot(_ sandboxEnvironmentSnapshotId: String) -> Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentSnapshot {
        .init(contract: contract, reasoningEngineId: reasoningEngineId, sandboxEnvironmentSnapshotId: sandboxEnvironmentSnapshotId)
    }
}

extension Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentSnapshot {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSnapshot {
        try await self.contract.reasoningEngines.sandboxEnvironmentSnapshots.get(reasoningEngineId: self.reasoningEngineId, sandboxEnvironmentSnapshotId: self.sandboxEnvironmentSnapshotId)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.sandboxEnvironmentSnapshots.delete(reasoningEngineId: self.reasoningEngineId, sandboxEnvironmentSnapshotId: self.sandboxEnvironmentSnapshotId)
    }
}
