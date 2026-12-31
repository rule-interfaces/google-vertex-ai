public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7

extension Google.VertexAI.Path.PersistentResource {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let persistentResourceId: String
    }
}

extension Google.VertexAI.Path.PersistentResource {
    public var operations: Google.VertexAI.Path.PersistentResource.Operations { .init(contract: contract, persistentResourceId: persistentResourceId) }
}

extension Google.VertexAI.Path.PersistentResource.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.persistentResources.operations.list(
            persistentResourceId: self.persistentResourceId,
            GoogleVertexAIContracts7.PersistentResources.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
