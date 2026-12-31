public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.DeploymentResourcePool {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let deploymentResourcePoolId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.DeploymentResourcePool {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.DeploymentResourcePool.Operation {
        .init(contract: contract, deploymentResourcePoolId: deploymentResourcePoolId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.DeploymentResourcePool.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.deploymentResourcePools.operations.cancel(deploymentResourcePoolId: self.deploymentResourcePoolId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.deploymentResourcePools.operations.get(
            deploymentResourcePoolId: self.deploymentResourcePoolId,
            operationId: self.operationId,
            GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.deploymentResourcePools.operations.delete(deploymentResourcePoolId: self.deploymentResourcePoolId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.deploymentResourcePools.operations.wait(
            deploymentResourcePoolId: self.deploymentResourcePoolId,
            operationId: self.operationId,
            GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
