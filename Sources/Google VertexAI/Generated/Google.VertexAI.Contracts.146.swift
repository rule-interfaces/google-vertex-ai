public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.NotebookRuntime {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let notebookRuntimeId: String
    }
}

extension Google.VertexAI.Path.NotebookRuntime {
    public var operations: Google.VertexAI.Path.NotebookRuntime.Operations { .init(contract: contract, notebookRuntimeId: notebookRuntimeId) }
}

extension Google.VertexAI.Path.NotebookRuntime.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.notebookRuntimes.operations.list(
            notebookRuntimeId: self.notebookRuntimeId,
            GoogleVertexAIContracts7.NotebookRuntimes.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
