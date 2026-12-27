public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location {
    public struct Publisher: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let publisherId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func publisher(_ publisherId: String) -> Google.VertexAI.Path.Project.Location.Publisher {
        .init(contract: contract, projectId: projectId, locationId: locationId, publisherId: publisherId)
    }
}
