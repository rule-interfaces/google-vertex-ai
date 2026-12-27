public import Byte
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router

extension Google.VertexAI.Path.Project.Location.Endpoint {
    public struct InvokeStep: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let endpointId: String
        package let invokeId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoint {
    public func invoke(_ invokeId: String) -> Google.VertexAI.Path.Project.Location.Endpoint.InvokeStep {
        .init(contract: contract, projectId: projectId, locationId: locationId, endpointId: endpointId, invokeId: invokeId)
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoint.InvokeStep {
    public func create(_ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Invoke.Request.CreateQuery, _ request: HTTP.Body.Media) async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.endpoints.invoke.create(projectId: self.projectId, locationId: self.locationId, endpointId: self.endpointId, invokeId: self.invokeId, query, request)
    }
}
