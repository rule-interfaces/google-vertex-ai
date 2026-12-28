public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct FeatureGroups: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var featureGroups: Google.VertexAI.Path.FeatureGroups { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct FeatureOnlineStores: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var featureOnlineStores: Google.VertexAI.Path.FeatureOnlineStores { .init(contract: contract) }
}
