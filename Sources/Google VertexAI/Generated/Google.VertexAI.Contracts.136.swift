public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7

extension Google.VertexAI.Path.MetadataStore.Execution {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let metadataStoreId: String
        package let executionId: String
    }
}

extension Google.VertexAI.Path.MetadataStore.Execution {
    public var operations: Google.VertexAI.Path.MetadataStore.Execution.Operations { .init(contract: contract, metadataStoreId: metadataStoreId, executionId: executionId) }
}

extension Google.VertexAI.Path.MetadataStore.Execution.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.metadataStores.executions.operations.list(
            metadataStoreId: self.metadataStoreId,
            executionId: self.executionId,
            GoogleVertexAIContracts7.MetadataStores.Executions.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
