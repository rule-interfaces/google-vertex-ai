public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct ServingProfiles: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var servingProfiles: Google.VertexAI.Path.ServingProfiles { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct Skills: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var skills: Google.VertexAI.Path.Skills { .init(contract: contract) }
}
