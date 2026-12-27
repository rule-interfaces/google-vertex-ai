public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Endpoint {
    public struct Responses: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let endpointId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoint {
    public var responses: Google.VertexAI.Path.Project.Location.Endpoint.Responses { .init(contract: contract, projectId: projectId, locationId: locationId, endpointId: endpointId) }
}
