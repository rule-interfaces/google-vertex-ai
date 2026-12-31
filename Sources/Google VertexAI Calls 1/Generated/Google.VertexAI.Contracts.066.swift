import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location {
    public struct Interactions: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var interactions: Google.VertexAI.Path.Project.Location.Interactions { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Interactions {
    public func create(
        fields: String? = nil,
        background: Bool? = nil,
        interaction: Google.VertexAI.GenaiVertexV1Interaction? = nil,
        store: Bool? = nil,
        stream: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1Interaction {
        try await self.contract.projects.locations.interactions.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.Create(background: background, interaction: interaction, store: store, stream: stream)
        )
    }

    public func createStream(
        fields: String? = nil,
        background: Bool? = nil,
        interaction: Google.VertexAI.GenaiVertexV1Interaction? = nil,
        store: Bool? = nil,
        stream: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1InteractionStreamingEvent {
        try await self.contract.projects.locations.interactions.createStream(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.CreateStreamQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.CreateStream(background: background, interaction: interaction, store: store, stream: stream)
        )
    }
}
