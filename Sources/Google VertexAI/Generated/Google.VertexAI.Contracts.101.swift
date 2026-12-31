public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7

extension Google.VertexAI.Path.Featurestore.EntityType {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featurestoreId: String
        package let entityTypeId: String
    }
}

extension Google.VertexAI.Path.Featurestore.EntityType {
    public var operations: Google.VertexAI.Path.Featurestore.EntityType.Operations { .init(contract: contract, featurestoreId: featurestoreId, entityTypeId: entityTypeId) }
}

extension Google.VertexAI.Path.Featurestore.EntityType.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.featurestores.entityTypes.operations.list(
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
