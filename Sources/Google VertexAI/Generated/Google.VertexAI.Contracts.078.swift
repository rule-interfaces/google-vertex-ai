public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.FeatureOnlineStore {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featureOnlineStoreId: String
    }
}

extension Google.VertexAI.Path.FeatureOnlineStore {
    public var operations: Google.VertexAI.Path.FeatureOnlineStore.Operations { .init(contract: contract, featureOnlineStoreId: featureOnlineStoreId) }
}
