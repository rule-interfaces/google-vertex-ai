public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct Schedule: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let scheduleId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func schedule(_ scheduleId: String) -> Google.VertexAI.Path.Project.Location.Schedule { .init(contract: contract, projectId: projectId, locationId: locationId, scheduleId: scheduleId) }
}

extension Google.VertexAI.Path.Project.Location.Schedule {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Schedule {
        try await self.contract.projects.locations.schedules.get(
            projectId: self.projectId,
            locationId: self.locationId,
            scheduleId: self.scheduleId,
            GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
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
        state: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Update.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Schedule {
        try await self.contract.projects.locations.schedules.update(
            projectId: self.projectId,
            locationId: self.locationId,
            scheduleId: self.scheduleId,
            GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Update(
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

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.schedules.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            scheduleId: self.scheduleId,
            GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.DeleteQuery(fields: fields)
        )
    }

    public func pause(_ request: JSON) async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.schedules.pause(projectId: self.projectId, locationId: self.locationId, scheduleId: self.scheduleId, request)
    }

    public func resume(catchUp: Bool? = nil) async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.schedules.resume(
            projectId: self.projectId,
            locationId: self.locationId,
            scheduleId: self.scheduleId,
            GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Resume(catchUp: catchUp)
        )
    }
}
