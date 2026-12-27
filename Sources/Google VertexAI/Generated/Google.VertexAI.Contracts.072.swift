public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.FeatureGroup {
    public struct Feature: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featureGroupId: String
        package let featureId: String
    }
}

extension Google.VertexAI.Path.FeatureGroup {
    public func feature(_ featureId: String) -> Google.VertexAI.Path.FeatureGroup.Feature { .init(contract: contract, featureGroupId: featureGroupId, featureId: featureId) }
}
