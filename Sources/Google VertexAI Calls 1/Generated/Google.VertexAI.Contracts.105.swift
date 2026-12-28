public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Publisher {
    public struct V1: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let publisherId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher {
    public var v1: Google.VertexAI.Path.Project.Location.Publisher.V1 { .init(contract: contract, projectId: projectId, locationId: locationId, publisherId: publisherId) }
}
