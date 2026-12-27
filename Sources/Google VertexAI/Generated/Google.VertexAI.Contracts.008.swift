public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Project.Location {
    public struct TaskStore: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let taskStoreId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func taskStore(_ taskStoreId: String) -> Google.VertexAI.Path.Project.Location.TaskStore {
        .init(contract: contract, projectId: projectId, locationId: locationId, taskStoreId: taskStoreId)
    }
}
