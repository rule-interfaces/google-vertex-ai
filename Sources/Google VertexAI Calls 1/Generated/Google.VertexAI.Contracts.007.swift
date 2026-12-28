public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct DeploymentResourcePools: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var deploymentResourcePools: Google.VertexAI.Path.DeploymentResourcePools { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct Endpoints: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var endpoints: Google.VertexAI.Path.Endpoints { .init(contract: contract) }
}
