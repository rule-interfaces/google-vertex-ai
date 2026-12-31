public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct ModelDeploymentMonitoringJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var modelDeploymentMonitoringJobs: Google.VertexAI.Path.Project.Location.ModelDeploymentMonitoringJobs { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.ModelDeploymentMonitoringJobs {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListModelDeploymentMonitoringJobsResponse {
        try await self.contract.projects.locations.modelDeploymentMonitoringJobs.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, readMask: readMask, fields: fields)
        )
    }

    public func create(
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
        scheduleState: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Create.ScheduleState? = nil,
        state: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Create.State? = nil,
        statsAnomaliesBaseDirectory: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringJob {
        try await self.contract.projects.locations.modelDeploymentMonitoringJobs.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Create(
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
}
