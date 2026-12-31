public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7

extension Google.VertexAI.Path.RagCorpus.RagFile {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let ragCorporaId: String
        package let ragFileId: String
    }
}

extension Google.VertexAI.Path.RagCorpus.RagFile {
    public var operations: Google.VertexAI.Path.RagCorpus.RagFile.Operations { .init(contract: contract, ragCorporaId: ragCorporaId, ragFileId: ragFileId) }
}

extension Google.VertexAI.Path.RagCorpus.RagFile.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.ragCorpora.ragFiles.operations.list(
            ragCorporaId: self.ragCorporaId,
            ragFileId: self.ragFileId,
            GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
