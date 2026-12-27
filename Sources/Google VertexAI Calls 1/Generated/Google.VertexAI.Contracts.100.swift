public import Byte
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Publisher.V1 {
    public struct Response: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let publisherId: String
        package let responseId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher.V1 {
    public func response(_ responseId: String) -> Google.VertexAI.Path.Project.Location.Publisher.V1.Response {
        .init(contract: contract, projectId: projectId, locationId: locationId, publisherId: publisherId, responseId: responseId)
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher.V1.Response {
    public func get() async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.publishers.v1.responses.get(projectId: self.projectId, locationId: self.locationId, publisherId: self.publisherId, responseId: self.responseId)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.publishers.v1.responses.delete(projectId: self.projectId, locationId: self.locationId, publisherId: self.publisherId, responseId: self.responseId)
    }
}
