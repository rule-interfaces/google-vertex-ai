public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.ReasoningEngine {
    public struct Memory: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
        package let memoryId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine {
    public func memory(_ memoryId: String) -> Google.VertexAI.Path.ReasoningEngine.Memory { .init(contract: contract, reasoningEngineId: reasoningEngineId, memoryId: memoryId) }
}
