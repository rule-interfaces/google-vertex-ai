public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct TaskStore: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let taskStoreId: String
    }
}

extension Google.VertexAI.Path {
    public func taskStore(_ taskStoreId: String) -> Google.VertexAI.Path.TaskStore { .init(contract: contract, taskStoreId: taskStoreId) }
}
