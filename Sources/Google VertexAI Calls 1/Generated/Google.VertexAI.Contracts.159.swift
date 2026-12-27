public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Endpoint {
    public struct DeployedModel: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let endpointId: String
        package let deployedModelId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoint {
    public func deployedModel(_ deployedModelId: String) -> Google.VertexAI.Path.Project.Location.Endpoint.DeployedModel {
        .init(contract: contract, projectId: projectId, locationId: locationId, endpointId: endpointId, deployedModelId: deployedModelId)
    }
}
