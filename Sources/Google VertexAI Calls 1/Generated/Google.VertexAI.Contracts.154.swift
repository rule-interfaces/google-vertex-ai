public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Endpoint {
    public struct Chat: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let endpointId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoint {
    public var chat: Google.VertexAI.Path.Project.Location.Endpoint.Chat { .init(contract: contract, projectId: projectId, locationId: locationId, endpointId: endpointId) }
}
