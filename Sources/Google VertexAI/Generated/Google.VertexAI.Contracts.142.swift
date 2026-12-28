public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct NotebookExecutionJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let notebookExecutionJobId: String
    }
}

extension Google.VertexAI.Path {
    public func notebookExecutionJob(_ notebookExecutionJobId: String) -> Google.VertexAI.Path.NotebookExecutionJob { .init(contract: contract, notebookExecutionJobId: notebookExecutionJobId) }
}
