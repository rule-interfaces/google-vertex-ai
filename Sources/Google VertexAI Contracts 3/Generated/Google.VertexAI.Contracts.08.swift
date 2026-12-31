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

extension GoogleVertexAIContracts3.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HyperparameterTuningJobs: HyperparameterTuningJobs.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations { get }
            func cancel(projectId: String, locationId: String, hyperparameterTuningJobId: String, _ request: JSON) async throws(Google.VertexAI.Failure)
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListHyperparameterTuningJobsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.CreateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1HyperparameterTuningJob
            func get(
                projectId: String,
                locationId: String,
                hyperparameterTuningJobId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1HyperparameterTuningJob
            func delete(
                projectId: String,
                locationId: String,
                hyperparameterTuningJobId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs: HTTP.Interface {}

extension GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "hyperparameterTuningJobs"
        HTTP.Segment.Value<String>(ending: ":cancel")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "hyperparameterTuningJobs"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "hyperparameterTuningJobs"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.Create.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "hyperparameterTuningJobs"
        \.hyperparameterTuningJobId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "hyperparameterTuningJobs"
        \.hyperparameterTuningJobId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs {
    public enum Request {}
}

extension GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readMask = readMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Google.VertexAI.GoogleRpcStatus?
        public var labels: [String: String]?
        @Named("maxFailedTrialCount")
        public var maxFailedTrialCount: Int32?
        @Named("maxTrialCount")
        public var maxTrialCount: Int32?
        public var name: String?
        @Named("parallelTrialCount")
        public var parallelTrialCount: Int32?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.Create.State?
        @Named("studySpec")
        public var studySpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpec?
        @Named("trialJobSpec")
        public var trialJobSpec: Google.VertexAI.GoogleCloudAiplatformV1CustomJobSpec?
        public var trials: [Google.VertexAI.GoogleCloudAiplatformV1Trial]?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            labels: [String: String]? = nil,
            maxFailedTrialCount: Int32? = nil,
            maxTrialCount: Int32? = nil,
            name: String? = nil,
            parallelTrialCount: Int32? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.Create.State? = nil,
            studySpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpec? = nil,
            trialJobSpec: Google.VertexAI.GoogleCloudAiplatformV1CustomJobSpec? = nil,
            trials: [Google.VertexAI.GoogleCloudAiplatformV1Trial]? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.endTime = endTime
            self.error = error
            self.labels = labels
            self.maxFailedTrialCount = maxFailedTrialCount
            self.maxTrialCount = maxTrialCount
            self.name = name
            self.parallelTrialCount = parallelTrialCount
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.startTime = startTime
            self.state = state
            self.studySpec = studySpec
            self.trialJobSpec = trialJobSpec
            self.trials = trials
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JOB_STATE_UNSPECIFIED": .jobStateUnspecified
            case "JOB_STATE_QUEUED": .jobStateQueued
            case "JOB_STATE_PENDING": .jobStatePending
            case "JOB_STATE_RUNNING": .jobStateRunning
            case "JOB_STATE_SUCCEEDED": .jobStateSucceeded
            case "JOB_STATE_FAILED": .jobStateFailed
            case "JOB_STATE_CANCELLING": .jobStateCancelling
            case "JOB_STATE_CANCELLED": .jobStateCancelled
            case "JOB_STATE_PAUSED": .jobStatePaused
            case "JOB_STATE_EXPIRED": .jobStateExpired
            case "JOB_STATE_UPDATING": .jobStateUpdating
            case "JOB_STATE_PARTIALLY_SUCCEEDED": .jobStatePartiallySucceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jobStateUnspecified: "JOB_STATE_UNSPECIFIED"
        case .jobStateQueued: "JOB_STATE_QUEUED"
        case .jobStatePending: "JOB_STATE_PENDING"
        case .jobStateRunning: "JOB_STATE_RUNNING"
        case .jobStateSucceeded: "JOB_STATE_SUCCEEDED"
        case .jobStateFailed: "JOB_STATE_FAILED"
        case .jobStateCancelling: "JOB_STATE_CANCELLING"
        case .jobStateCancelled: "JOB_STATE_CANCELLED"
        case .jobStatePaused: "JOB_STATE_PAUSED"
        case .jobStateExpired: "JOB_STATE_EXPIRED"
        case .jobStateUpdating: "JOB_STATE_UPDATING"
        case .jobStatePartiallySucceeded: "JOB_STATE_PARTIALLY_SUCCEEDED"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jobStateUnspecified
        case jobStateQueued
        case jobStatePending
        case jobStateRunning
        case jobStateSucceeded
        case jobStateFailed
        case jobStateCancelling
        case jobStateCancelled
        case jobStatePaused
        case jobStateExpired
        case jobStateUpdating
        case jobStatePartiallySucceeded
        case other(String)
    }
}
