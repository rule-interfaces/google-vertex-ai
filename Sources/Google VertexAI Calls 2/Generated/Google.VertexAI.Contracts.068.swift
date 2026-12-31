public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.ModelDeploymentMonitoringJob {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let modelDeploymentMonitoringJobId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ModelDeploymentMonitoringJob {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Project.Location.ModelDeploymentMonitoringJob.Operation {
        .init(contract: contract, projectId: projectId, locationId: locationId, modelDeploymentMonitoringJobId: modelDeploymentMonitoringJobId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Project.Location.ModelDeploymentMonitoringJob.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.modelDeploymentMonitoringJobs.operations.cancel(
            projectId: self.projectId,
            locationId: self.locationId,
            modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId,
            operationId: self.operationId
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.modelDeploymentMonitoringJobs.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId,
            operationId: self.operationId,
            GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.modelDeploymentMonitoringJobs.operations.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId,
            operationId: self.operationId
        )
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.modelDeploymentMonitoringJobs.operations.wait(
            projectId: self.projectId,
            locationId: self.locationId,
            modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId,
            operationId: self.operationId,
            GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
