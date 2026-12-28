public import Byte
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location {
    public struct InteractionsHttpStep: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let interactionsHttpId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func interactionsHttp(_ interactionsHttpId: String) -> Google.VertexAI.Path.Project.Location.InteractionsHttpStep {
        .init(contract: contract, projectId: projectId, locationId: locationId, interactionsHttpId: interactionsHttpId)
    }
}

extension Google.VertexAI.Path.Project.Location.InteractionsHttpStep {
    public func cancel() async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.interactionsHttp.cancel(projectId: self.projectId, locationId: self.locationId, interactionsHttpId: self.interactionsHttpId)
    }

    public func get(lastEventId: String? = nil, stream: Bool? = nil) async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.interactionsHttp.get(
            projectId: self.projectId,
            locationId: self.locationId,
            interactionsHttpId: self.interactionsHttpId,
            GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp.Request.GetQuery(lastEventId: lastEventId, stream: stream)
        )
    }
}
