public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7

extension Google.VertexAI.Path.MetadataStore.Context {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let metadataStoreId: String
        package let contextId: String
    }
}

extension Google.VertexAI.Path.MetadataStore.Context {
    public var operations: Google.VertexAI.Path.MetadataStore.Context.Operations { .init(contract: contract, metadataStoreId: metadataStoreId, contextId: contextId) }
}

extension Google.VertexAI.Path.MetadataStore.Context.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.metadataStores.contexts.operations.list(
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId,
            GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
