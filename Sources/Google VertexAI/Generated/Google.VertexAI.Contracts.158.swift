public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct NotebookRuntime: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let notebookRuntimeId: String
    }
}

extension Google.VertexAI.Path {
    public func notebookRuntime(_ notebookRuntimeId: String) -> Google.VertexAI.Path.NotebookRuntime { .init(contract: contract, notebookRuntimeId: notebookRuntimeId) }
}
