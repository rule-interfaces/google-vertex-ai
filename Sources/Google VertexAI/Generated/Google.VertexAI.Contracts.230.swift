public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.TaskStore {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let taskStoreId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.TaskStore {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.TaskStore.Operation { .init(contract: contract, taskStoreId: taskStoreId, operationId: operationId) }
}

extension Google.VertexAI.Path.TaskStore.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) { try await self.contract.taskStores.operations.cancel(taskStoreId: self.taskStoreId, operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.taskStores.operations.get(taskStoreId: self.taskStoreId, operationId: self.operationId, GoogleVertexAIContracts8.TaskStores.Operations.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.taskStores.operations.delete(taskStoreId: self.taskStoreId, operationId: self.operationId) }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.taskStores.operations.wait(
            taskStoreId: self.taskStoreId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.TaskStores.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
