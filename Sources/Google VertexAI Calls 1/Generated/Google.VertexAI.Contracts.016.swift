public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct PersistentResources: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var persistentResources: Google.VertexAI.Path.PersistentResources { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct PipelineJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var pipelineJobs: Google.VertexAI.Path.PipelineJobs { .init(contract: contract) }
}
