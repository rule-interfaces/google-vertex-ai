public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.PersistentResource {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let persistentResourceId: String
    }
}

extension Google.VertexAI.Path.Project.Location.PersistentResource {
    public var operations: Google.VertexAI.Path.Project.Location.PersistentResource.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, persistentResourceId: persistentResourceId)
    }
}

extension Google.VertexAI.Path.Project.Location.PersistentResource.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.persistentResources.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            persistentResourceId: self.persistentResourceId,
            GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess
            )
        )
    }
}
