public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location {
    public struct TaskStores: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var taskStores: Google.VertexAI.Path.Project.Location.TaskStores { .init(contract: contract, projectId: projectId, locationId: locationId) }
}
