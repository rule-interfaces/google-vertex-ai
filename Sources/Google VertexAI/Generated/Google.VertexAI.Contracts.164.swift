public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct RagCorpus: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let ragCorporaId: String
    }
}

extension Google.VertexAI.Path {
    public func ragCorpus(_ ragCorporaId: String) -> Google.VertexAI.Path.RagCorpus { .init(contract: contract, ragCorporaId: ragCorporaId) }
}
