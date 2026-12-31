public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.ReasoningEngine {
    public struct Sessions: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine {
    public var sessions: Google.VertexAI.Path.ReasoningEngine.Sessions { .init(contract: contract, reasoningEngineId: reasoningEngineId) }
}
