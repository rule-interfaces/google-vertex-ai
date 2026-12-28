public import Byte
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.VertexAI.Path.Project.Location.Publisher.File.Content {
    public struct Download: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let publisherId: String
        package let fileId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher.File.Content {
    public var download: Google.VertexAI.Path.Project.Location.Publisher.File.Content.Download {
        .init(contract: contract, projectId: projectId, locationId: locationId, publisherId: publisherId, fileId: fileId)
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher.File.Content.Download {
    public func media(range: String? = nil) async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.publishers.files.content.download.media(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            fileId: self.fileId,
            GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download.Request.MediaHeaders(range: range)
        ).body
    }

    public func mediaReply(range: String? = nil) async throws(Google.VertexAI.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]> {
        try await self.contract.projects.locations.publishers.files.content.download.media(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            fileId: self.fileId,
            GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download.Request.MediaHeaders(range: range)
        )
    }
}
