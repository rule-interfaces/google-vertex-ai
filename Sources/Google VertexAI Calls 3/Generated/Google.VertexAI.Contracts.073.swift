public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.FeatureGroup {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featureGroupId: String
    }
}

extension Google.VertexAI.Path.FeatureGroup {
    public var operations: Google.VertexAI.Path.FeatureGroup.Operations { .init(contract: contract, featureGroupId: featureGroupId) }
}
