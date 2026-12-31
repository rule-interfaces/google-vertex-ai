public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentSnapshot {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
        package let sandboxEnvironmentSnapshotId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentSnapshot {
    public var operations: Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentSnapshot.Operations {
        .init(contract: contract, reasoningEngineId: reasoningEngineId, sandboxEnvironmentSnapshotId: sandboxEnvironmentSnapshotId)
    }
}
