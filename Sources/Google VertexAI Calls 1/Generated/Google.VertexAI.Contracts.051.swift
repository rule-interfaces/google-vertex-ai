public import Byte
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router

extension Google.VertexAI.Path.Project.Location.Endpoints.GoogleStep.Science {
    public struct Inference: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoints.GoogleStep.Science {
    public var inference: Google.VertexAI.Path.Project.Location.Endpoints.GoogleStep.Science.Inference { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Endpoints.GoogleStep.Science.Inference {
    public func create(
        _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue.Science.Inference.Request.CreateQuery,
        _ request: HTTP.Body.Media
    ) async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.endpoints.googleValue.science.inference.create(projectId: self.projectId, locationId: self.locationId, query, request)
    }
}
