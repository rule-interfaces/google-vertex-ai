public import Byte
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router

extension Google.VertexAI.Path.Project.Location.Endpoints.Openapi {
    public struct Responses: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoints.Openapi {
    public var responses: Google.VertexAI.Path.Project.Location.Endpoints.Openapi.Responses { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Endpoints.Openapi.Responses {
    public func create(
        _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Responses.Request.CreateQuery,
        _ request: HTTP.Body.Media
    ) async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.endpoints.openapi.responses.create(projectId: self.projectId, locationId: self.locationId, query, request)
    }
}
