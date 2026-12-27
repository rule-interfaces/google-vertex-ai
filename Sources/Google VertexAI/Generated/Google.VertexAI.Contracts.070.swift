public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.FeatureGroup {
    public struct Features: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featureGroupId: String
    }
}

extension Google.VertexAI.Path.FeatureGroup {
    public var features: Google.VertexAI.Path.FeatureGroup.Features { .init(contract: contract, featureGroupId: featureGroupId) }
}
