public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.ReasoningEngine {
    public struct Memories: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine {
    public var memories: Google.VertexAI.Path.ReasoningEngine.Memories { .init(contract: contract, reasoningEngineId: reasoningEngineId) }
}
