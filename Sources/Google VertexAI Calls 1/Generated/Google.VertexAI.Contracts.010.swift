public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct Interactions: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var interactions: Google.VertexAI.Path.Interactions { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct MemoryBanks: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var memoryBanks: Google.VertexAI.Path.MemoryBanks { .init(contract: contract) }
}
