public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Endpoints.GoogleStep {
    public struct Science: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoints.GoogleStep {
    public var science: Google.VertexAI.Path.Project.Location.Endpoints.GoogleStep.Science { .init(contract: contract, projectId: projectId, locationId: locationId) }
}
