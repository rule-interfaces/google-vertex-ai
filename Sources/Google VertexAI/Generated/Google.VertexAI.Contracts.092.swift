public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.FeatureOnlineStore {
    public struct FeatureView: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featureOnlineStoreId: String
        package let featureViewId: String
    }
}

extension Google.VertexAI.Path.FeatureOnlineStore {
    public func featureView(_ featureViewId: String) -> Google.VertexAI.Path.FeatureOnlineStore.FeatureView {
        .init(contract: contract, featureOnlineStoreId: featureOnlineStoreId, featureViewId: featureViewId)
    }
}
