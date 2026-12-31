public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9

extension Google.VertexAI.Path.Project.Location.TaskStore {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let taskStoreId: String
    }
}

extension Google.VertexAI.Path.Project.Location.TaskStore {
    public var operations: Google.VertexAI.Path.Project.Location.TaskStore.Operations { .init(contract: contract, projectId: projectId, locationId: locationId, taskStoreId: taskStoreId) }
}

extension Google.VertexAI.Path.Project.Location.TaskStore.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.taskStores.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            taskStoreId: self.taskStoreId,
            GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
