public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.ModelDeploymentMonitoringJob {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let modelDeploymentMonitoringJobId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.ModelDeploymentMonitoringJob {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.ModelDeploymentMonitoringJob.Operation {
        .init(contract: contract, modelDeploymentMonitoringJobId: modelDeploymentMonitoringJobId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.ModelDeploymentMonitoringJob.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.modelDeploymentMonitoringJobs.operations.cancel(modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.modelDeploymentMonitoringJobs.operations.get(
            modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.modelDeploymentMonitoringJobs.operations.delete(modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.modelDeploymentMonitoringJobs.operations.wait(
            modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
