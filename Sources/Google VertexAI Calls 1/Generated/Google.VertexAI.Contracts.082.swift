public import Coder
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct Schedules: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var schedules: Google.VertexAI.Path.Project.Location.Schedules { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Schedules {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSchedulesResponse {
        try await self.contract.projects.locations.schedules.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        allowQueueing: Bool? = nil,
        catchUp: Bool? = nil,
        createNotebookExecutionJobRequest: Google.VertexAI.GoogleCloudAiplatformV1CreateNotebookExecutionJobRequest? = nil,
        createPipelineJobRequest: Google.VertexAI.GoogleCloudAiplatformV1CreatePipelineJobRequest? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        cron: String? = nil,
        displayName: String? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastPauseTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastResumeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastScheduledRunResponse: Google.VertexAI.GoogleCloudAiplatformV1ScheduleRunResponse? = nil,
        maxConcurrentActiveRunCount: Coder::Coder.Text<Int64>? = nil,
        maxConcurrentRunCount: Coder::Coder.Text<Int64>? = nil,
        maxRunCount: Coder::Coder.Text<Int64>? = nil,
        name: String? = nil,
        nextRunTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        startedRunCount: Coder::Coder.Text<Int64>? = nil,
        state: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Create.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Schedule {
        try await self.contract.projects.locations.schedules.create(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.createRequest(
                allowQueueing: allowQueueing,
                catchUp: catchUp,
                createNotebookExecutionJobRequest: createNotebookExecutionJobRequest,
                createPipelineJobRequest: createPipelineJobRequest,
                createTime: createTime,
                cron: cron,
                displayName: displayName,
                endTime: endTime,
                lastPauseTime: lastPauseTime,
                lastResumeTime: lastResumeTime,
                lastScheduledRunResponse: lastScheduledRunResponse,
                maxConcurrentActiveRunCount: maxConcurrentActiveRunCount,
                maxConcurrentRunCount: maxConcurrentRunCount,
                maxRunCount: maxRunCount,
                name: name,
                nextRunTime: nextRunTime,
                startTime: startTime,
                startedRunCount: startedRunCount,
                state: state,
                updateTime: updateTime
            )
        )
    }

    @inline(never)
    private static func createRequest(
        allowQueueing: Bool? = nil,
        catchUp: Bool? = nil,
        createNotebookExecutionJobRequest: Google.VertexAI.GoogleCloudAiplatformV1CreateNotebookExecutionJobRequest? = nil,
        createPipelineJobRequest: Google.VertexAI.GoogleCloudAiplatformV1CreatePipelineJobRequest? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        cron: String? = nil,
        displayName: String? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastPauseTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastResumeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastScheduledRunResponse: Google.VertexAI.GoogleCloudAiplatformV1ScheduleRunResponse? = nil,
        maxConcurrentActiveRunCount: Coder::Coder.Text<Int64>? = nil,
        maxConcurrentRunCount: Coder::Coder.Text<Int64>? = nil,
        maxRunCount: Coder::Coder.Text<Int64>? = nil,
        name: String? = nil,
        nextRunTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        startedRunCount: Coder::Coder.Text<Int64>? = nil,
        state: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Create.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) -> GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Create {
        GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Create(
            allowQueueing: allowQueueing,
            catchUp: catchUp,
            createNotebookExecutionJobRequest: createNotebookExecutionJobRequest,
            createPipelineJobRequest: createPipelineJobRequest,
            createTime: createTime,
            cron: cron,
            displayName: displayName,
            endTime: endTime,
            lastPauseTime: lastPauseTime,
            lastResumeTime: lastResumeTime,
            lastScheduledRunResponse: lastScheduledRunResponse,
            maxConcurrentActiveRunCount: maxConcurrentActiveRunCount,
            maxConcurrentRunCount: maxConcurrentRunCount,
            maxRunCount: maxRunCount,
            name: name,
            nextRunTime: nextRunTime,
            startTime: startTime,
            startedRunCount: startedRunCount,
            state: state,
            updateTime: updateTime
        )
    }
}
