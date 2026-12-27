public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location {
    public struct Publishers: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var publishers: Google.VertexAI.Path.Project.Location.Publishers { .init(contract: contract, projectId: projectId, locationId: locationId) }
}
