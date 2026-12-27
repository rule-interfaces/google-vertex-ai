public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct TaskStores: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var taskStores: Google.VertexAI.Path.TaskStores { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct Tensorboards: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var tensorboards: Google.VertexAI.Path.Tensorboards { .init(contract: contract) }
}
