public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6

extension Google.VertexAI.Path.DeploymentResourcePool {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let deploymentResourcePoolId: String
    }
}

extension Google.VertexAI.Path.DeploymentResourcePool {
    public var operations: Google.VertexAI.Path.DeploymentResourcePool.Operations { .init(contract: contract, deploymentResourcePoolId: deploymentResourcePoolId) }
}

extension Google.VertexAI.Path.DeploymentResourcePool.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.deploymentResourcePools.operations.list(
            deploymentResourcePoolId: self.deploymentResourcePoolId,
            GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
