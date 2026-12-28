public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct Schedules: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var schedules: Google.VertexAI.Path.Schedules { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct SemanticGovernancePolicies: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var semanticGovernancePolicies: Google.VertexAI.Path.SemanticGovernancePolicies { .init(contract: contract) }
}
