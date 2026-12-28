public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.RagCorpus {
    public struct RagFiles: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let ragCorporaId: String
    }
}

extension Google.VertexAI.Path.RagCorpus {
    public var ragFiles: Google.VertexAI.Path.RagCorpus.RagFiles { .init(contract: contract, ragCorporaId: ragCorporaId) }
}
