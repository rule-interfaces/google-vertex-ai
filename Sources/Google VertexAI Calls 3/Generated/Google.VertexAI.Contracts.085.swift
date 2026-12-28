public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct Featurestore: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let featurestoreId: String
    }
}

extension Google.VertexAI.Path {
    public func featurestore(_ featurestoreId: String) -> Google.VertexAI.Path.Featurestore { .init(contract: contract, featurestoreId: featurestoreId) }
}
