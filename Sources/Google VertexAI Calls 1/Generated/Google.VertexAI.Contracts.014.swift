public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct NotebookRuntimes: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var notebookRuntimes: Google.VertexAI.Path.NotebookRuntimes { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct OnlineEvaluators: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var onlineEvaluators: Google.VertexAI.Path.OnlineEvaluators { .init(contract: contract) }
}
