public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.ReasoningEngine.SandboxEnvironment {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
        package let sandboxEnvironmentId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine.SandboxEnvironment {
    public var operations: Google.VertexAI.Path.ReasoningEngine.SandboxEnvironment.Operations {
        .init(contract: contract, reasoningEngineId: reasoningEngineId, sandboxEnvironmentId: sandboxEnvironmentId)
    }
}
