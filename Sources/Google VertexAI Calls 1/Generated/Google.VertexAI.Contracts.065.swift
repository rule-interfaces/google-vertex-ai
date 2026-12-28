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
        background: Bool? = nil,
        interaction: Google.VertexAI.GenaiVertexV1Interaction? = nil,
        store: Bool? = nil,
        stream: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1Interaction {
        try await self.contract.projects.locations.interactions.create(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.createRequest(background: background, interaction: interaction, store: store, stream: stream)
        )
    }

    @inline(never)
    private static func createRequest(
        background: Bool? = nil,
        interaction: Google.VertexAI.GenaiVertexV1Interaction? = nil,
        store: Bool? = nil,
        stream: Bool? = nil
    ) -> GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.Create {
        GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.Create(background: background, interaction: interaction, store: store, stream: stream)
    }

    public func createStream(
        background: Bool? = nil,
        interaction: Google.VertexAI.GenaiVertexV1Interaction? = nil,
        store: Bool? = nil,
        stream: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1InteractionStreamingEvent {
        try await self.contract.projects.locations.interactions.createStream(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.createStreamRequest(background: background, interaction: interaction, store: store, stream: stream)
        )
    }

    @inline(never)
    private static func createStreamRequest(
        background: Bool? = nil,
        interaction: Google.VertexAI.GenaiVertexV1Interaction? = nil,
        store: Bool? = nil,
        stream: Bool? = nil
    ) -> GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.CreateStream {
        GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.CreateStream(background: background, interaction: interaction, store: store, stream: stream)
    }
}
