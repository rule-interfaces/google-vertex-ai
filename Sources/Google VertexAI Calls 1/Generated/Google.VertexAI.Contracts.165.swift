public import Byte
import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Endpoint {
    public struct Response: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let endpointId: String
        package let responseId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoint {
    public func response(_ responseId: String) -> Google.VertexAI.Path.Project.Location.Endpoint.Response {
        .init(contract: contract, projectId: projectId, locationId: locationId, endpointId: endpointId, responseId: responseId)
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoint.Response {
    public func get() async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.endpoints.responses.get(projectId: self.projectId, locationId: self.locationId, endpointId: self.endpointId, responseId: self.responseId)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.endpoints.responses.delete(projectId: self.projectId, locationId: self.locationId, endpointId: self.endpointId, responseId: self.responseId)
    }
}
