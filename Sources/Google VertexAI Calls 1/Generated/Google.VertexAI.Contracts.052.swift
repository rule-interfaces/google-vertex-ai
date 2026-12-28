public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Endpoints {
    public struct Openapi: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoints {
    public var openapi: Google.VertexAI.Path.Project.Location.Endpoints.Openapi { .init(contract: contract, projectId: projectId, locationId: locationId) }
}
