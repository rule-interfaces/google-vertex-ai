public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Publisher.Model {
    public struct Invoke: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let publisherId: String
        package let modelId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher.Model {
    public var invoke: Google.VertexAI.Path.Project.Location.Publisher.Model.Invoke {
        .init(contract: contract, projectId: projectId, locationId: locationId, publisherId: publisherId, modelId: modelId)
    }
}
