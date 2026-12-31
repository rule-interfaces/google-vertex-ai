public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct Model: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let modelId: String
    }
}

extension Google.VertexAI.Path {
    public func model(_ modelId: String) -> Google.VertexAI.Path.Model { .init(contract: contract, modelId: modelId) }
}
