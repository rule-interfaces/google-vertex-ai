public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location {
    public struct Skills: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var skills: Google.VertexAI.Path.Project.Location.Skills { .init(contract: contract, projectId: projectId, locationId: locationId) }
}
