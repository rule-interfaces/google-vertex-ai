public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Featurestore.EntityType {
    public struct Feature: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featurestoreId: String
        package let entityTypeId: String
        package let featureId: String
    }
}

extension Google.VertexAI.Path.Featurestore.EntityType {
    public func feature(_ featureId: String) -> Google.VertexAI.Path.Featurestore.EntityType.Feature {
        .init(contract: contract, featurestoreId: featurestoreId, entityTypeId: entityTypeId, featureId: featureId)
    }
}
