public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Endpoint.DeployedModel {
    public struct Invoke: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let endpointId: String
        package let deployedModelId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoint.DeployedModel {
    public var invoke: Google.VertexAI.Path.Project.Location.Endpoint.DeployedModel.Invoke {
        .init(contract: contract, projectId: projectId, locationId: locationId, endpointId: endpointId, deployedModelId: deployedModelId)
    }
}
