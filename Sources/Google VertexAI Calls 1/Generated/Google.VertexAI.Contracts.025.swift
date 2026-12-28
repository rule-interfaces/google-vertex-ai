public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct SpecialistPools: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var specialistPools: Google.VertexAI.Path.SpecialistPools { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct Studies: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var studies: Google.VertexAI.Path.Studies { .init(contract: contract) }
}
