public import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON

extension Google.VertexAI.Path.Project.Location.Publisher {
    public struct Files: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let publisherId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher {
    public var files: Google.VertexAI.Path.Project.Location.Publisher.Files { .init(contract: contract, projectId: projectId, locationId: locationId, publisherId: publisherId) }
}

extension Google.VertexAI.Path.Project.Location.Publisher.Files {
    public func list(limit: Int32? = nil, page: String? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListFilesResponse {
        try await self.contract.projects.locations.publishers.files.list(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request.ListQuery(limit: limit, page: page, fields: fields)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request.CreateQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ClaudeFile {
        try await self.contract.projects.locations.publishers.files.create(projectId: self.projectId, locationId: self.locationId, publisherId: self.publisherId, query, request)
    }
}
