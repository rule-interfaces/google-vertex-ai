public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleVertexAIContracts5.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schedules: Schedules.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations { get }
            func pause(projectId: String, locationId: String, scheduleId: String, _ request: JSON) async throws(Google.VertexAI.Failure)
            func resume(
                projectId: String,
                locationId: String,
                scheduleId: String,
                _ request: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Resume
            ) async throws(Google.VertexAI.Failure)
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSchedulesResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.CreateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Schedule
            func get(
                projectId: String,
                locationId: String,
                scheduleId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Schedule
            func update(
                projectId: String,
                locationId: String,
                scheduleId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Schedule
            func delete(
                projectId: String,
                locationId: String,
                scheduleId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules: HTTP.Interface {}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "schedules"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "schedules"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Create.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "schedules"
        \.scheduleId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "schedules"
        \.scheduleId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Update.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "schedules"
        \.scheduleId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Pause: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "schedules"
        HTTP.Segment.Value<String>(ending: ":pause")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Resume: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "schedules"
        HTTP.Segment.Value<String>(ending: ":resume")
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Resume.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules {
    public enum Request {}
}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, orderBy: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        public var state: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Create.State?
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
            state: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Create.State? = nil,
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

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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
        public var state: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Update.State?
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
            state: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Update.State? = nil,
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

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resume: Hashable, Sendable, JSON.Coded {
        @Named("catchUp")
        public var catchUp: Bool?

        public init(catchUp: Bool? = nil) {
            self.catchUp = catchUp
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Create.State {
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

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case paused
        case completed
        case other(String)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Update.State {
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

extension GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case paused
        case completed
        case other(String)
    }
}
