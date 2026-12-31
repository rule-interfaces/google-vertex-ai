public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Featurestore {
    public struct EntityType: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featurestoreId: String
        package let entityTypeId: String
    }
}

extension Google.VertexAI.Path.Featurestore {
    public func entityType(_ entityTypeId: String) -> Google.VertexAI.Path.Featurestore.EntityType { .init(contract: contract, featurestoreId: featurestoreId, entityTypeId: entityTypeId) }
}
