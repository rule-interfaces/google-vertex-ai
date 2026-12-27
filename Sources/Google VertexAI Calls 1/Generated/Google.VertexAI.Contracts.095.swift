public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Publisher {
    public struct Models: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let publisherId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher {
    public var models: Google.VertexAI.Path.Project.Location.Publisher.Models { .init(contract: contract, projectId: projectId, locationId: locationId, publisherId: publisherId) }
}
