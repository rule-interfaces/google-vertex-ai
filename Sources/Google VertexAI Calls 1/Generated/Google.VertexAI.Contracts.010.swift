public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct IndexEndpoints: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var indexEndpoints: Google.VertexAI.Path.IndexEndpoints { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct Indexes: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var indexes: Google.VertexAI.Path.Indexes { .init(contract: contract) }
}
