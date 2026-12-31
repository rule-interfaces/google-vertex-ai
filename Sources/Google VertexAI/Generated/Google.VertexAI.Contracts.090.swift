public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.FeatureOnlineStore {
    public struct FeatureViews: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featureOnlineStoreId: String
    }
}

extension Google.VertexAI.Path.FeatureOnlineStore {
    public var featureViews: Google.VertexAI.Path.FeatureOnlineStore.FeatureViews { .init(contract: contract, featureOnlineStoreId: featureOnlineStoreId) }
}
