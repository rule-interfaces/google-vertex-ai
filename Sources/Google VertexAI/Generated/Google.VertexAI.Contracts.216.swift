public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.TaskStore {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let taskStoreId: String
    }
}

extension Google.VertexAI.Path.TaskStore {
    public var operations: Google.VertexAI.Path.TaskStore.Operations { .init(contract: contract, taskStoreId: taskStoreId) }
}

extension Google.VertexAI.Path.TaskStore.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.taskStores.operations.list(
            taskStoreId: self.taskStoreId,
            GoogleVertexAIContracts8.TaskStores.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
