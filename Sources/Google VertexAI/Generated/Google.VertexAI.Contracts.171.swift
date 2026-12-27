public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.ReasoningEngine {
    public struct RuntimeRevisions: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine {
    public var runtimeRevisions: Google.VertexAI.Path.ReasoningEngine.RuntimeRevisions { .init(contract: contract, reasoningEngineId: reasoningEngineId) }
}
