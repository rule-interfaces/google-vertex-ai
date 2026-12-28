public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct NotebookExecutionJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var notebookExecutionJobs: Google.VertexAI.Path.NotebookExecutionJobs { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct NotebookRuntimeTemplates: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var notebookRuntimeTemplates: Google.VertexAI.Path.NotebookRuntimeTemplates { .init(contract: contract) }
}
