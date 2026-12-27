public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.MetadataStore {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let metadataStoreId: String
    }
}

extension Google.VertexAI.Path.MetadataStore {
    public var operations: Google.VertexAI.Path.MetadataStore.Operations { .init(contract: contract, metadataStoreId: metadataStoreId) }
}

extension Google.VertexAI.Path.MetadataStore.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.metadataStores.operations.list(
            metadataStoreId: self.metadataStoreId,
            GoogleVertexAIContracts7.MetadataStores.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
