public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Schedule: Hashable, Sendable, JSON.Coded {
        @Named("allowQueueing")
        public var allowQueueing: Bool?
        @Named("catchUp")
        public var catchUp: Bool?
        @Named("createNotebookExecutionJobRequest")
        public var createNotebookExecutionJobRequest: Google.VertexAI.GoogleCloudAiplatformV1CreateNotebookExecutionJobRequest?
        @Named("createPipelineJobRequest")
        public var createPipelineJobRequest: Google.VertexAI.GoogleCloudAiplatformV1CreatePipelineJobRequest?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var cron: String?
        @Named("displayName")
        public var displayName: String?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastPauseTime")
        public var lastPauseTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastResumeTime")
        public var lastResumeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastScheduledRunResponse")
        public var lastScheduledRunResponse: Google.VertexAI.GoogleCloudAiplatformV1ScheduleRunResponse?
        @Named("maxConcurrentActiveRunCount")
        public var maxConcurrentActiveRunCount: Coder::Coder.Text<Int64>?
        @Named("maxConcurrentRunCount")
        public var maxConcurrentRunCount: Coder::Coder.Text<Int64>?
        @Named("maxRunCount")
        public var maxRunCount: Coder::Coder.Text<Int64>?
        public var name: String?
        @Named("nextRunTime")
        public var nextRunTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("startedRunCount")
        public var startedRunCount: Coder::Coder.Text<Int64>?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1Schedule.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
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
            state: Google.VertexAI.GoogleCloudAiplatformV1Schedule.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.allowQueueing = allowQueueing
            self.catchUp = catchUp
            self.createNotebookExecutionJobRequest = createNotebookExecutionJobRequest
            self.createPipelineJobRequest = createPipelineJobRequest
            self.createTime = createTime
            self.cron = cron
            self.displayName = displayName
            self.endTime = endTime
            self.lastPauseTime = lastPauseTime
            self.lastResumeTime = lastResumeTime
            self.lastScheduledRunResponse = lastScheduledRunResponse
            self.maxConcurrentActiveRunCount = maxConcurrentActiveRunCount
            self.maxConcurrentRunCount = maxConcurrentRunCount
            self.maxRunCount = maxRunCount
            self.name = name
            self.nextRunTime = nextRunTime
            self.startTime = startTime
            self.startedRunCount = startedRunCount
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Schedule.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "PAUSED": .paused
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .paused: "PAUSED"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Schedule {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case paused
        case completed
        case other(String)
    }
}
