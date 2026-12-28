public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct NotebookRuntimeTemplate: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let notebookRuntimeTemplateId: String
    }
}

extension Google.VertexAI.Path {
    public func notebookRuntimeTemplate(_ notebookRuntimeTemplateId: String) -> Google.VertexAI.Path.NotebookRuntimeTemplate {
        .init(contract: contract, notebookRuntimeTemplateId: notebookRuntimeTemplateId)
    }
}
