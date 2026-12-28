public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct MetadataStores: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var metadataStores: Google.VertexAI.Path.MetadataStores { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct MigratableResources: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var migratableResources: Google.VertexAI.Path.MigratableResources { .init(contract: contract) }
}
