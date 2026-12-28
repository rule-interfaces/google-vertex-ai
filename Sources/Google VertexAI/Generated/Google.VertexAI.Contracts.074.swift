public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct FeatureGroup: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featureGroupId: String
    }
}

extension Google.VertexAI.Path {
    public func featureGroup(_ featureGroupId: String) -> Google.VertexAI.Path.FeatureGroup { .init(contract: contract, featureGroupId: featureGroupId) }
}
