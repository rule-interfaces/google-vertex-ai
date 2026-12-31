public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.FeatureOnlineStore.FeatureView {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featureOnlineStoreId: String
        package let featureViewId: String
    }
}

extension Google.VertexAI.Path.FeatureOnlineStore.FeatureView {
    public var operations: Google.VertexAI.Path.FeatureOnlineStore.FeatureView.Operations { .init(contract: contract, featureOnlineStoreId: featureOnlineStoreId, featureViewId: featureViewId) }
}
