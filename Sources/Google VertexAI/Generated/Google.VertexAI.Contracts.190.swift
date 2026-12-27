public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.ReasoningEngine {
    public struct Session: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
        package let sessionId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine {
    public func session(_ sessionId: String) -> Google.VertexAI.Path.ReasoningEngine.Session { .init(contract: contract, reasoningEngineId: reasoningEngineId, sessionId: sessionId) }
}
