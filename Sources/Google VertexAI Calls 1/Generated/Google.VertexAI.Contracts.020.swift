import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types

extension Google.VertexAI.Path.RagEngineConfig {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path.RagEngineConfig {
    public var operations: Google.VertexAI.Path.RagEngineConfig.Operations { .init(contract: contract) }
}

extension Google.VertexAI.Path.RagEngineConfig.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.ragEngineConfig.operations.list(
            GoogleVertexAIContracts7.RagEngineConfig.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess, fields: fields)
        )
    }
}
