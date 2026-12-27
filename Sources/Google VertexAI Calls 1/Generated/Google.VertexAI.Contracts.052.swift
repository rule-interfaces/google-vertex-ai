public import Byte
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router

extension Google.VertexAI.Path.Project.Location.Endpoints.Openapi {
    public struct Completions: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoints.Openapi {
    public var completions: Google.VertexAI.Path.Project.Location.Endpoints.Openapi.Completions { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Endpoints.Openapi.Completions {
    public func create(
        _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Completions.Request.CreateQuery,
        _ request: HTTP.Body.Media
    ) async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.endpoints.openapi.completions.create(projectId: self.projectId, locationId: self.locationId, query, request)
    }
}
