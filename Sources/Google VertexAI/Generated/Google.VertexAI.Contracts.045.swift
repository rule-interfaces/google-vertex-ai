public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct Voice: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let voiceId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func voice(_ voiceId: String) -> Google.VertexAI.Path.Project.Location.Voice { .init(contract: contract, projectId: projectId, locationId: locationId, voiceId: voiceId) }
}

extension Google.VertexAI.Path.Project.Location.Voice {
    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.voices.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            voiceId: self.voiceId,
            GoogleVertexAIContracts6.Projects.Locations.Voices.Request.DeleteQuery(fields: fields)
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1Voice {
        try await self.contract.projects.locations.voices.get(
            projectId: self.projectId,
            locationId: self.locationId,
            voiceId: self.voiceId,
            GoogleVertexAIContracts6.Projects.Locations.Voices.Request.GetQuery(fields: fields)
        )
    }
}
