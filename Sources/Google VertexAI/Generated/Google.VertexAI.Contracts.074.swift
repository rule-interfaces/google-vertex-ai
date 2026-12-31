public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct DeploymentResourcePool: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let deploymentResourcePoolId: String
    }
}

extension Google.VertexAI.Path {
    public func deploymentResourcePool(_ deploymentResourcePoolId: String) -> Google.VertexAI.Path.DeploymentResourcePool {
        .init(contract: contract, deploymentResourcePoolId: deploymentResourcePoolId)
    }
}
