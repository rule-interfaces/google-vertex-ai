import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct Voices: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var voices: Google.VertexAI.Path.Project.Location.Voices { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Voices {
    public func create(voice: Google.VertexAI.GenaiVertexV1Voice, fields: String? = nil, store: Bool? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1Voice {
        try await self.contract.projects.locations.voices.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts6.Projects.Locations.Voices.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts6.Projects.Locations.Voices.Request.Create(voice: voice, store: store)
        )
    }

    public func list(
        accent: [String]? = nil,
        context: [String]? = nil,
        gender: [String]? = nil,
        languageCode: [String]? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        persona: [String]? = nil,
        pitch: [String]? = nil,
        regionCode: [String]? = nil,
        search: String? = nil,
        type: [String]? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLearningVertexApiInteractionsV1ListVoicesResponse {
        try await self.contract.projects.locations.voices.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts6.Projects.Locations.Voices.Request.ListQuery(
                accent: accent,
                context: context,
                gender: gender,
                languageCode: languageCode,
                pageSize: pageSize,
                pageToken: pageToken,
                persona: persona,
                pitch: pitch,
                regionCode: regionCode,
                search: search,
                type: type,
                fields: fields
            )
        )
    }
}
