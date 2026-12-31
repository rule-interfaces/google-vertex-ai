public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct ModelDeploymentMonitoringJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let modelDeploymentMonitoringJobId: String
    }
}

extension Google.VertexAI.Path {
    public func modelDeploymentMonitoringJob(_ modelDeploymentMonitoringJobId: String) -> Google.VertexAI.Path.ModelDeploymentMonitoringJob {
        .init(contract: contract, modelDeploymentMonitoringJobId: modelDeploymentMonitoringJobId)
    }
}
