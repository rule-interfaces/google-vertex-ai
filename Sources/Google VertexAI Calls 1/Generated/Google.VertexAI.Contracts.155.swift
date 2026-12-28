public import Byte
import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router

extension Google.VertexAI.Path.Project.Location.Endpoint.Chat {
    public struct Completions: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let endpointId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoint.Chat {
    public var completions: Google.VertexAI.Path.Project.Location.Endpoint.Chat.Completions { .init(contract: contract, projectId: projectId, locationId: locationId, endpointId: endpointId) }
}

extension Google.VertexAI.Path.Project.Location.Endpoint.Chat.Completions {
    public func create(_ request: HTTP.Body.Media) async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.endpoints.chat.completions.create(projectId: self.projectId, locationId: self.locationId, endpointId: self.endpointId, request)
    }
}
