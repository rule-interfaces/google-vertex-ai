public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.TaskStore {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let taskStoreId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.TaskStore {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Project.Location.TaskStore.Operation {
        .init(contract: contract, projectId: projectId, locationId: locationId, taskStoreId: taskStoreId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Project.Location.TaskStore.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.taskStores.operations.cancel(projectId: self.projectId, locationId: self.locationId, taskStoreId: self.taskStoreId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.taskStores.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            taskStoreId: self.taskStoreId,
            operationId: self.operationId,
            GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.taskStores.operations.delete(projectId: self.projectId, locationId: self.locationId, taskStoreId: self.taskStoreId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.taskStores.operations.wait(
            projectId: self.projectId,
            locationId: self.locationId,
            taskStoreId: self.taskStoreId,
            operationId: self.operationId,
            GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
