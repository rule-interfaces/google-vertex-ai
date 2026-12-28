public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct Publishers: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var publishers: Google.VertexAI.Path.Publishers { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct RagCorpora: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var ragCorpora: Google.VertexAI.Path.RagCorpora { .init(contract: contract) }
}
