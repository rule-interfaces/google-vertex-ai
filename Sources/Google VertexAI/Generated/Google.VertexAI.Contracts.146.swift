public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Model {
    public struct Evaluations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let modelId: String
    }
}

extension Google.VertexAI.Path.Model {
    public var evaluations: Google.VertexAI.Path.Model.Evaluations { .init(contract: contract, modelId: modelId) }
}
