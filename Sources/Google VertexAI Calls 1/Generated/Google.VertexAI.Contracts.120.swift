public import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct CachedContent: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let cachedContentId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func cachedContent(_ cachedContentId: String) -> Google.VertexAI.Path.Project.Location.CachedContent {
        .init(contract: contract, projectId: projectId, locationId: locationId, cachedContentId: cachedContentId)
    }
}

extension Google.VertexAI.Path.Project.Location.CachedContent {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CachedContent {
        try await self.contract.projects.locations.cachedContents.get(projectId: self.projectId, locationId: self.locationId, cachedContentId: self.cachedContentId)
    }

    public func update(
        _ query: GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CachedContent {
        try await self.contract.projects.locations.cachedContents.update(projectId: self.projectId, locationId: self.locationId, cachedContentId: self.cachedContentId, query, request)
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.cachedContents.delete(projectId: self.projectId, locationId: self.locationId, cachedContentId: self.cachedContentId)
    }
}
