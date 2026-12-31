public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct OnlineEvaluator: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let onlineEvaluatorId: String
    }
}

extension Google.VertexAI.Path {
    public func onlineEvaluator(_ onlineEvaluatorId: String) -> Google.VertexAI.Path.OnlineEvaluator { .init(contract: contract, onlineEvaluatorId: onlineEvaluatorId) }
}
