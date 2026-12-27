public import Coder
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct ModelDeploymentMonitoringJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let modelDeploymentMonitoringJobId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func modelDeploymentMonitoringJob(_ modelDeploymentMonitoringJobId: String) -> Google.VertexAI.Path.Project.Location.ModelDeploymentMonitoringJob {
        .init(contract: contract, projectId: projectId, locationId: locationId, modelDeploymentMonitoringJobId: modelDeploymentMonitoringJobId)
    }
}

extension Google.VertexAI.Path.Project.Location.ModelDeploymentMonitoringJob {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringJob {
        try await self.contract.projects.locations.modelDeploymentMonitoringJobs.get(
            projectId: self.projectId,
            locationId: self.locationId,
            modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId
        )
    }

    public func update(
        _ query: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.modelDeploymentMonitoringJobs.update(
            projectId: self.projectId,
            locationId: self.locationId,
            modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId,
            query,
            request
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.modelDeploymentMonitoringJobs.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId
        )
    }

    public func pause(_ request: JSON) async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.modelDeploymentMonitoringJobs.pause(
            projectId: self.projectId,
            locationId: self.locationId,
            modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId,
            request
        )
    }

    public func resume(_ request: JSON) async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.modelDeploymentMonitoringJobs.resume(
            projectId: self.projectId,
            locationId: self.locationId,
            modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId,
            request
        )
    }

    public func searchModelDeploymentMonitoringStatsAnomalies(
        deployedModelId: String,
        objectives: [Google.VertexAI.GoogleCloudAiplatformV1SearchModelDeploymentMonitoringStatsAnomaliesRequestStatsAnomaliesObjective],
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        featureDisplayName: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SearchModelDeploymentMonitoringStatsAnomaliesResponse {
        try await self.contract.projects.locations.modelDeploymentMonitoringJobs.searchModelDeploymentMonitoringStatsAnomalies(
            projectId: self.projectId,
            locationId: self.locationId,
            modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId,
            GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.SearchModelDeploymentMonitoringStatsAnomalies(
                deployedModelId: deployedModelId,
                objectives: objectives,
                endTime: endTime,
                featureDisplayName: featureDisplayName,
                pageSize: pageSize,
                pageToken: pageToken,
                startTime: startTime
            )
        )
    }
}
