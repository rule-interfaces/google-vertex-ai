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
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleVertexAIContracts4.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotebookExecutionJobs: NotebookExecutionJobs.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations { get }
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListNotebookExecutionJobsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.CreateQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                notebookExecutionJobId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJob
            func delete(
                projectId: String,
                locationId: String,
                notebookExecutionJobId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs: HTTP.Interface {}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookExecutionJobs"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookExecutionJobs"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.Create.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookExecutionJobs"
        \.notebookExecutionJobId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookExecutionJobs"
        \.notebookExecutionJobId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs {
    public enum Request {}
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var view: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.ListQuery.View?
        public var fields: String?

        public init(
            filter: String? = nil,
            orderBy: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            view: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.ListQuery.View? = nil,
            fields: String? = nil
        ) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.view = view
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("notebookExecutionJobId")
        public var notebookExecutionJobId: String?
        public var fields: String?

        public init(notebookExecutionJobId: String? = nil, fields: String? = nil) {
            self.notebookExecutionJobId = notebookExecutionJobId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("customEnvironmentSpec")
        public var customEnvironmentSpec: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobCustomEnvironmentSpec?
        @Named("dataformRepositorySource")
        public var dataformRepositorySource: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobDataformRepositorySource?
        @Named("directNotebookSource")
        public var directNotebookSource: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobDirectNotebookSource?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("executionTimeout")
        public var executionTimeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("executionUser")
        public var executionUser: String?
        @Named("gcsNotebookSource")
        public var gcsNotebookSource: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobGcsNotebookSource?
        @Named("gcsOutputUri")
        public var gcsOutputUri: String?
        @Named("jobState")
        public var jobState: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.Create.JobState?
        @Named("kernelName")
        public var kernelName: String?
        public var labels: [String: String]?
        public var name: String?
        @Named("notebookRuntimeTemplateResourceName")
        public var notebookRuntimeTemplateResourceName: String?
        @Named("scheduleResourceName")
        public var scheduleResourceName: String?
        @Named("serviceAccount")
        public var serviceAccount: String?
        public var status: Google.VertexAI.GoogleRpcStatus?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("workbenchRuntime")
        public var workbenchRuntime: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobWorkbenchRuntime?

        @inline(never)
        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customEnvironmentSpec: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobCustomEnvironmentSpec? = nil,
            dataformRepositorySource: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobDataformRepositorySource? = nil,
            directNotebookSource: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobDirectNotebookSource? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            executionTimeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            executionUser: String? = nil,
            gcsNotebookSource: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobGcsNotebookSource? = nil,
            gcsOutputUri: String? = nil,
            jobState: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.Create.JobState? = nil,
            kernelName: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            notebookRuntimeTemplateResourceName: String? = nil,
            scheduleResourceName: String? = nil,
            serviceAccount: String? = nil,
            status: Google.VertexAI.GoogleRpcStatus? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            workbenchRuntime: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobWorkbenchRuntime? = nil
        ) {
            self.createTime = createTime
            self.customEnvironmentSpec = customEnvironmentSpec
            self.dataformRepositorySource = dataformRepositorySource
            self.directNotebookSource = directNotebookSource
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.executionTimeout = executionTimeout
            self.executionUser = executionUser
            self.gcsNotebookSource = gcsNotebookSource
            self.gcsOutputUri = gcsOutputUri
            self.jobState = jobState
            self.kernelName = kernelName
            self.labels = labels
            self.name = name
            self.notebookRuntimeTemplateResourceName = notebookRuntimeTemplateResourceName
            self.scheduleResourceName = scheduleResourceName
            self.serviceAccount = serviceAccount
            self.status = status
            self.updateTime = updateTime
            self.workbenchRuntime = workbenchRuntime
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var view: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.GetQuery.View?
        public var fields: String?

        public init(view: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.GetQuery.View? = nil, fields: String? = nil) {
            self.view = view
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.ListQuery.View {
    public var description: String { rawValue }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.ListQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notebookExecutionJobViewUnspecified = "NOTEBOOK_EXECUTION_JOB_VIEW_UNSPECIFIED"
        case notebookExecutionJobViewBasic = "NOTEBOOK_EXECUTION_JOB_VIEW_BASIC"
        case notebookExecutionJobViewFull = "NOTEBOOK_EXECUTION_JOB_VIEW_FULL"
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.Create.JobState {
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

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.Create {
    public enum JobState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.GetQuery.View {
    public var description: String { rawValue }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.GetQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notebookExecutionJobViewUnspecified = "NOTEBOOK_EXECUTION_JOB_VIEW_UNSPECIFIED"
        case notebookExecutionJobViewBasic = "NOTEBOOK_EXECUTION_JOB_VIEW_BASIC"
        case notebookExecutionJobViewFull = "NOTEBOOK_EXECUTION_JOB_VIEW_FULL"
    }
}
