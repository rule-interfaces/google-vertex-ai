import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import JSON

extension Google.VertexAI.Path.Project.Location.Agent {
    public struct Interaction: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let agentId: String
        package let interactionId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Agent {
    public func interaction(_ interactionId: String) -> Google.VertexAI.Path.Project.Location.Agent.Interaction {
        .init(contract: contract, projectId: projectId, locationId: locationId, agentId: agentId, interactionId: interactionId)
    }
}

extension Google.VertexAI.Path.Project.Location.Agent.Interaction {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.agents.interactions.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            agentId: self.agentId,
            interactionId: self.interactionId,
            GoogleVertexAIContracts1.Projects.Locations.Agents.Interactions.Request.DeleteQuery(fields: fields)
        )
    }
}
