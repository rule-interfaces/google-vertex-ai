public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7

extension Google.VertexAI.Path.NotebookRuntimeTemplate {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let notebookRuntimeTemplateId: String
    }
}

extension Google.VertexAI.Path.NotebookRuntimeTemplate {
    public var operations: Google.VertexAI.Path.NotebookRuntimeTemplate.Operations { .init(contract: contract, notebookRuntimeTemplateId: notebookRuntimeTemplateId) }
}

extension Google.VertexAI.Path.NotebookRuntimeTemplate.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.notebookRuntimeTemplates.operations.list(
            notebookRuntimeTemplateId: self.notebookRuntimeTemplateId,
            GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
