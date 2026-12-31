public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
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

extension GoogleVertexAIContracts6.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TuningJobs: TuningJobs.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations { get }
            func cancel(projectId: String, locationId: String, tuningJobId: String, _ request: JSON) async throws(Google.VertexAI.Failure)
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListTuningJobsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.CreateQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TuningJob
            func get(
                projectId: String,
                locationId: String,
                tuningJobId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TuningJob
            func rebaseTunedModel(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.RebaseTunedModelQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.RebaseTunedModel
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TuningJobs: HTTP.Interface {}

extension GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tuningJobs"
        HTTP.Segment.Value<String>(ending: ":cancel")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TuningJobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tuningJobs"
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tuningJobs"
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.Create.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tuningJobs"
        \.tuningJobId
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TuningJobs.RebaseTunedModel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tuningJobs:rebaseTunedModel"
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.RebaseTunedModelQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.RebaseTunedModel.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TuningJobs {
    public enum Request {}
}

extension GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("baseModel")
        public var baseModel: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Google.VertexAI.GoogleRpcStatus?
        @Named("evaluateDatasetRuns")
        public var evaluateDatasetRuns: [Google.VertexAI.GoogleCloudAiplatformV1EvaluateDatasetRun]?
        public var experiment: String?
        @Named("gcsMetricsUri")
        public var gcsMetricsUri: String?
        public var labels: [String: String]?
        public var name: String?
        @Named("preTunedModel")
        public var preTunedModel: Google.VertexAI.GoogleCloudAiplatformV1PreTunedModel?
        @Named("preferenceOptimizationSpec")
        public var preferenceOptimizationSpec: Google.VertexAI.GoogleCloudAiplatformV1PreferenceOptimizationSpec?
        @Named("serviceAccount")
        public var serviceAccount: String?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.Create.State?
        @Named("supervisedTuningSpec")
        public var supervisedTuningSpec: Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningSpec?
        @Named("tunedModel")
        public var tunedModel: Google.VertexAI.GoogleCloudAiplatformV1TunedModel?
        @Named("tunedModelDisplayName")
        public var tunedModelDisplayName: String?
        @Named("tuningDataStats")
        public var tuningDataStats: Google.VertexAI.GoogleCloudAiplatformV1TuningDataStats?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            baseModel: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            evaluateDatasetRuns: [Google.VertexAI.GoogleCloudAiplatformV1EvaluateDatasetRun]? = nil,
            experiment: String? = nil,
            gcsMetricsUri: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            preTunedModel: Google.VertexAI.GoogleCloudAiplatformV1PreTunedModel? = nil,
            preferenceOptimizationSpec: Google.VertexAI.GoogleCloudAiplatformV1PreferenceOptimizationSpec? = nil,
            serviceAccount: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.Create.State? = nil,
            supervisedTuningSpec: Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningSpec? = nil,
            tunedModel: Google.VertexAI.GoogleCloudAiplatformV1TunedModel? = nil,
            tunedModelDisplayName: String? = nil,
            tuningDataStats: Google.VertexAI.GoogleCloudAiplatformV1TuningDataStats? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.baseModel = baseModel
            self.createTime = createTime
            self.description = description
            self.encryptionSpec = encryptionSpec
            self.endTime = endTime
            self.error = error
            self.evaluateDatasetRuns = evaluateDatasetRuns
            self.experiment = experiment
            self.gcsMetricsUri = gcsMetricsUri
            self.labels = labels
            self.name = name
            self.preTunedModel = preTunedModel
            self.preferenceOptimizationSpec = preferenceOptimizationSpec
            self.serviceAccount = serviceAccount
            self.startTime = startTime
            self.state = state
            self.supervisedTuningSpec = supervisedTuningSpec
            self.tunedModel = tunedModel
            self.tunedModelDisplayName = tunedModelDisplayName
            self.tuningDataStats = tuningDataStats
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RebaseTunedModelQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RebaseTunedModel: Hashable, Sendable, JSON.Coded {
        @Named("tunedModelRef")
        public var tunedModelRef: Google.VertexAI.GoogleCloudAiplatformV1TunedModelRef
        @Named("artifactDestination")
        public var artifactDestination: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination?
        @Named("deployToSameEndpoint")
        public var deployToSameEndpoint: Bool?
        @Named("tuningJob")
        public var tuningJob: Google.VertexAI.Indirect<Google.VertexAI.GoogleCloudAiplatformV1TuningJob>?

        public init(
            tunedModelRef: Google.VertexAI.GoogleCloudAiplatformV1TunedModelRef,
            artifactDestination: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil,
            deployToSameEndpoint: Bool? = nil,
            tuningJob: Google.VertexAI.Indirect<Google.VertexAI.GoogleCloudAiplatformV1TuningJob>? = nil
        ) {
            self.tunedModelRef = tunedModelRef
            self.artifactDestination = artifactDestination
            self.deployToSameEndpoint = deployToSameEndpoint
            self.tuningJob = tuningJob
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.Create.State {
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

extension GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.Create {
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
