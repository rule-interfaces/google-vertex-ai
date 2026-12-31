public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Featurestore.EntityType {
    public struct Features: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featurestoreId: String
        package let entityTypeId: String
    }
}

extension Google.VertexAI.Path.Featurestore.EntityType {
    public var features: Google.VertexAI.Path.Featurestore.EntityType.Features { .init(contract: contract, featurestoreId: featurestoreId, entityTypeId: entityTypeId) }
}
