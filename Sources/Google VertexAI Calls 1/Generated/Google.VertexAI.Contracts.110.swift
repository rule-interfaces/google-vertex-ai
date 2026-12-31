import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1

extension Google.VertexAI.Path.Project.Location.Publisher {
    public struct File: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let publisherId: String
        package let fileId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher {
    public func file(_ fileId: String) -> Google.VertexAI.Path.Project.Location.Publisher.File {
        .init(contract: contract, projectId: projectId, locationId: locationId, publisherId: publisherId, fileId: fileId)
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher.File {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ClaudeFile {
        try await self.contract.projects.locations.publishers.files.get(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            fileId: self.fileId,
            GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DeleteFileResponse {
        try await self.contract.projects.locations.publishers.files.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            fileId: self.fileId,
            GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request.DeleteQuery(fields: fields)
        )
    }
}
