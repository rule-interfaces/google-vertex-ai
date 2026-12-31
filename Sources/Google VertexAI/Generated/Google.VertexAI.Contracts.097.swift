public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Featurestore {
    public struct EntityTypes: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featurestoreId: String
    }
}

extension Google.VertexAI.Path.Featurestore {
    public var entityTypes: Google.VertexAI.Path.Featurestore.EntityTypes { .init(contract: contract, featurestoreId: featurestoreId) }
}
