public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Agent {
    public struct Interactions: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let agentId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Agent {
    public var interactions: Google.VertexAI.Path.Project.Location.Agent.Interactions { .init(contract: contract, projectId: projectId, locationId: locationId, agentId: agentId) }
}
