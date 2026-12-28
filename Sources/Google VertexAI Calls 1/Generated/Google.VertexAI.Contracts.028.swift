public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct Project: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
    }
}

extension Google.VertexAI.Path {
    public func project(_ projectId: String) -> Google.VertexAI.Path.Project { .init(contract: contract, projectId: projectId) }
}
