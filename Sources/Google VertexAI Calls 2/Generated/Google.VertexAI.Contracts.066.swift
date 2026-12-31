public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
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
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringJob {
        try await self.contract.projects.locations.modelDeploymentMonitoringJobs.get(
            projectId: self.projectId,
            locationId: self.locationId,
            modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId,
            GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        analysisInstanceSchemaUri: String? = nil,
        bigqueryTables: [Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable]? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        enableMonitoringPipelineLogs: Bool? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        endpoint: String? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        labels: [String: String]? = nil,
        latestMonitoringPipelineMetadata: Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringJobLatestMonitoringPipelineMetadata? = nil,
        logTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        loggingSamplingStrategy: Google.VertexAI.GoogleCloudAiplatformV1SamplingStrategy? = nil,
        modelDeploymentMonitoringObjectiveConfigs: [Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringObjectiveConfig]? = nil,
        modelDeploymentMonitoringScheduleConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringScheduleConfig? = nil,
        modelMonitoringAlertConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringAlertConfig? = nil,
        name: String? = nil,
        nextScheduleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        predictInstanceSchemaUri: String? = nil,
        samplePredictInstance: JSON? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        scheduleState: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update.ScheduleState? = nil,
        state: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update.State? = nil,
        statsAnomaliesBaseDirectory: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.modelDeploymentMonitoringJobs.update(
            projectId: self.projectId,
            locationId: self.locationId,
            modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId,
            GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update(
                analysisInstanceSchemaUri: analysisInstanceSchemaUri,
                bigqueryTables: bigqueryTables,
                createTime: createTime,
                displayName: displayName,
                enableMonitoringPipelineLogs: enableMonitoringPipelineLogs,
                encryptionSpec: encryptionSpec,
                endpoint: endpoint,
                error: error,
                labels: labels,
                latestMonitoringPipelineMetadata: latestMonitoringPipelineMetadata,
                logTtl: logTtl,
                loggingSamplingStrategy: loggingSamplingStrategy,
                modelDeploymentMonitoringObjectiveConfigs: modelDeploymentMonitoringObjectiveConfigs,
                modelDeploymentMonitoringScheduleConfig: modelDeploymentMonitoringScheduleConfig,
                modelMonitoringAlertConfig: modelMonitoringAlertConfig,
                name: name,
                nextScheduleTime: nextScheduleTime,
                predictInstanceSchemaUri: predictInstanceSchemaUri,
                samplePredictInstance: samplePredictInstance,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                scheduleState: scheduleState,
                state: state,
                statsAnomaliesBaseDirectory: statsAnomaliesBaseDirectory,
                updateTime: updateTime
            )
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.modelDeploymentMonitoringJobs.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            modelDeploymentMonitoringJobId: self.modelDeploymentMonitoringJobId,
            GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.DeleteQuery(fields: fields)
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
        fields: String? = nil,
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
            GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.SearchModelDeploymentMonitoringStatsAnomaliesQuery(fields: fields),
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
