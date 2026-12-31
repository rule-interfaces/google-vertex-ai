public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7

extension Google.VertexAI.Path.ModelDeploymentMonitoringJob {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let modelDeploymentMonitoringJobId: String
    }
}

extension Google.VertexAI.Path.ModelDeploymentMonitoringJob {
    public var operations: Google.VertexAI.Path.ModelDeploymentMonitoringJob.Operations { .init(contract: contract, modelDeploymentMonitoringJobId: modelDeploymentMonitoringJobId) }
}

extension Google.VertexAI.Path.ModelDeploymentMonitoringJob.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.modelDeploymentMonitoringJobs.operations.list(
            modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId,
            GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
