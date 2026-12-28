public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentTemplate {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
        package let sandboxEnvironmentTemplateId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentTemplate {
    public var operations: Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentTemplate.Operations {
        .init(contract: contract, reasoningEngineId: reasoningEngineId, sandboxEnvironmentTemplateId: sandboxEnvironmentTemplateId)
    }
}
