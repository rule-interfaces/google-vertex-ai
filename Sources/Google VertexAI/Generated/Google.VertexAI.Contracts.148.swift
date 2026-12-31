public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Model {
    public struct Evaluation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let modelId: String
        package let evaluationId: String
    }
}

extension Google.VertexAI.Path.Model {
    public func evaluation(_ evaluationId: String) -> Google.VertexAI.Path.Model.Evaluation { .init(contract: contract, modelId: modelId, evaluationId: evaluationId) }
}
