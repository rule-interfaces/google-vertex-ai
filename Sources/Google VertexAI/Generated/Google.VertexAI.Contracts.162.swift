public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.RagCorpus {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let ragCorporaId: String
    }
}

extension Google.VertexAI.Path.RagCorpus {
    public var operations: Google.VertexAI.Path.RagCorpus.Operations { .init(contract: contract, ragCorporaId: ragCorporaId) }
}

extension Google.VertexAI.Path.RagCorpus.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.ragCorpora.operations.list(
            ragCorporaId: self.ragCorporaId,
            GoogleVertexAIContracts7.RagCorpora.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
