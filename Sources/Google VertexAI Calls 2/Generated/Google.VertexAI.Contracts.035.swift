public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct Interaction: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let interactionId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func interaction(_ interactionId: String) -> Google.VertexAI.Path.Project.Location.Interaction {
        .init(contract: contract, projectId: projectId, locationId: locationId, interactionId: interactionId)
    }
}

extension Google.VertexAI.Path.Project.Location.Interaction {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.interactions.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            interactionId: self.interactionId,
            GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.DeleteQuery(fields: fields)
        )
    }
}
