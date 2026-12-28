public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct FeatureOnlineStore: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featureOnlineStoreId: String
    }
}

extension Google.VertexAI.Path {
    public func featureOnlineStore(_ featureOnlineStoreId: String) -> Google.VertexAI.Path.FeatureOnlineStore { .init(contract: contract, featureOnlineStoreId: featureOnlineStoreId) }
}
