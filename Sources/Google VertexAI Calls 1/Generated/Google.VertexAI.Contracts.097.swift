public import Byte
public import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router

extension Google.VertexAI.Path.Project.Location.Publisher.V1 {
    public struct Decisions: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let publisherId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher.V1 {
    public var decisions: Google.VertexAI.Path.Project.Location.Publisher.V1.Decisions { .init(contract: contract, projectId: projectId, locationId: locationId, publisherId: publisherId) }
}

extension Google.VertexAI.Path.Project.Location.Publisher.V1.Decisions {
    public func create(_ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Decisions.Request.CreateQuery, _ request: HTTP.Body.Media) async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.publishers.v1.decisions.create(projectId: self.projectId, locationId: self.locationId, publisherId: self.publisherId, query, request)
    }
}
