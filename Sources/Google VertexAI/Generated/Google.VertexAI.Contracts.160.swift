public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.NotebookRuntime {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let notebookRuntimeId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.NotebookRuntime {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.NotebookRuntime.Operation { .init(contract: contract, notebookRuntimeId: notebookRuntimeId, operationId: operationId) }
}

extension Google.VertexAI.Path.NotebookRuntime.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) { try await self.contract.notebookRuntimes.operations.cancel(notebookRuntimeId: self.notebookRuntimeId, operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.notebookRuntimes.operations.get(
            notebookRuntimeId: self.notebookRuntimeId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.NotebookRuntimes.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.notebookRuntimes.operations.delete(notebookRuntimeId: self.notebookRuntimeId, operationId: self.operationId) }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.notebookRuntimes.operations.wait(
            notebookRuntimeId: self.notebookRuntimeId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.NotebookRuntimes.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
