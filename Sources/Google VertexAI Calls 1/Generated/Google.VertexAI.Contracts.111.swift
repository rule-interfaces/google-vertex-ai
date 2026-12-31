import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import JSON

extension Google.VertexAI.Path.Project.Location.Publisher.File {
    public struct Content: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let publisherId: String
        package let fileId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher.File {
    public var content: Google.VertexAI.Path.Project.Location.Publisher.File.Content {
        .init(contract: contract, projectId: projectId, locationId: locationId, publisherId: publisherId, fileId: fileId)
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher.File.Content {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.publishers.files.content.get(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            fileId: self.fileId,
            GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Request.GetQuery(fields: fields)
        )
    }
}
