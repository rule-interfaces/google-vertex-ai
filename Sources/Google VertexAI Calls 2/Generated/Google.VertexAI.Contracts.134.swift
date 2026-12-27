public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct ServingProfile: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let servingProfileId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func servingProfile(_ servingProfileId: String) -> Google.VertexAI.Path.Project.Location.ServingProfile {
        .init(contract: contract, projectId: projectId, locationId: locationId, servingProfileId: servingProfileId)
    }
}

extension Google.VertexAI.Path.Project.Location.ServingProfile {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ServingProfile {
        try await self.contract.projects.locations.servingProfiles.get(projectId: self.projectId, locationId: self.locationId, servingProfileId: self.servingProfileId)
    }

    public func update(
        _ query: GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ServingProfile {
        try await self.contract.projects.locations.servingProfiles.update(projectId: self.projectId, locationId: self.locationId, servingProfileId: self.servingProfileId, query, request)
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.servingProfiles.delete(projectId: self.projectId, locationId: self.locationId, servingProfileId: self.servingProfileId)
    }
}
