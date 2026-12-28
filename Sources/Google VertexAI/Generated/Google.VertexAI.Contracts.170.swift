public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.RagCorpus {
    public struct RagFile: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let ragCorporaId: String
        package let ragFileId: String
    }
}

extension Google.VertexAI.Path.RagCorpus {
    public func ragFile(_ ragFileId: String) -> Google.VertexAI.Path.RagCorpus.RagFile { .init(contract: contract, ragCorporaId: ragCorporaId, ragFileId: ragFileId) }
}
