public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct Index: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let indexId: String
    }
}

extension Google.VertexAI.Path {
    public func index(_ indexId: String) -> Google.VertexAI.Path.Index { .init(contract: contract, indexId: indexId) }
}
