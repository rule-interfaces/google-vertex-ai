public import Byte
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router

extension Google.VertexAI.Path.Project.Location {
    public struct InteractionsHttp: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var interactionsHttp: Google.VertexAI.Path.Project.Location.InteractionsHttp { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.InteractionsHttp {
    public func create(_ request: HTTP.Body.Media) async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.interactionsHttp.create(projectId: self.projectId, locationId: self.locationId, request)
    }
}
