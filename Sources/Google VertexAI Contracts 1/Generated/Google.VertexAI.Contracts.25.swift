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

extension GoogleVertexAIContracts1.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomJobs: CustomJobs.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations { get }
            func cancel(projectId: String, locationId: String, customJobId: String, _ request: JSON) async throws(Google.VertexAI.Failure)
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListCustomJobsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.CreateQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CustomJob
            func get(
                projectId: String,
                locationId: String,
                customJobId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CustomJob
            func delete(
                projectId: String,
                locationId: String,
                customJobId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CustomJobs: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "customJobs"
        HTTP.Segment.Value<String>(ending: ":cancel")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CustomJobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "customJobs"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "customJobs"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.Create.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "customJobs"
        \.customJobId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "customJobs"
        \.customJobId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CustomJobs {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request {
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
        @Named("jobSpec")
        public var jobSpec: Google.VertexAI.GoogleCloudAiplatformV1CustomJobSpec?
        public var labels: [String: String]?
        public var name: String?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.Create.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("webAccessUris")
        public var webAccessUris: [String: String]?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            jobSpec: Google.VertexAI.GoogleCloudAiplatformV1CustomJobSpec? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.Create.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            webAccessUris: [String: String]? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.endTime = endTime
            self.error = error
            self.jobSpec = jobSpec
            self.labels = labels
            self.name = name
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.startTime = startTime
            self.state = state
            self.updateTime = updateTime
            self.webAccessUris = webAccessUris
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.Create.State {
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

extension GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.Create {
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
