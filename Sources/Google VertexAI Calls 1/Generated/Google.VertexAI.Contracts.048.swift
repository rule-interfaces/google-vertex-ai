public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Endpoints {
    public struct GoogleStep: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoints {
    public var google: Google.VertexAI.Path.Project.Location.Endpoints.GoogleStep { .init(contract: contract, projectId: projectId, locationId: locationId) }
}
