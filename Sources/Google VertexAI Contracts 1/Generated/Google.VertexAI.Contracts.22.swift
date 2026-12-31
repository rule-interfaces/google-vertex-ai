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
    public struct BatchPredictionJobs: BatchPredictionJobs.Interface, Sendable {
        public protocol Interface {
            func cancel(projectId: String, locationId: String, batchPredictionJobId: String, _ request: JSON) async throws(Google.VertexAI.Failure)
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListBatchPredictionJobsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.CreateQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJob
            func get(
                projectId: String,
                locationId: String,
                batchPredictionJobId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJob
            func delete(
                projectId: String,
                locationId: String,
                batchPredictionJobId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "batchPredictionJobs"
        HTTP.Segment.Value<String>(ending: ":cancel")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "batchPredictionJobs"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "batchPredictionJobs"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.Create.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "batchPredictionJobs"
        \.batchPredictionJobId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "batchPredictionJobs"
        \.batchPredictionJobId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("completionStats")
        public var completionStats: Google.VertexAI.GoogleCloudAiplatformV1CompletionStats?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dedicatedResources")
        public var dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1BatchDedicatedResources?
        @Named("disableContainerLogging")
        public var disableContainerLogging: Bool?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Google.VertexAI.GoogleRpcStatus?
        @Named("explanationSpec")
        public var explanationSpec: Google.VertexAI.GoogleCloudAiplatformV1ExplanationSpec?
        @Named("generateExplanation")
        public var generateExplanation: Bool?
        @Named("inputConfig")
        public var inputConfig: Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobInputConfig?
        @Named("instanceConfig")
        public var instanceConfig: Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobInstanceConfig?
        public var labels: [String: String]?
        @Named("manualBatchTuningParameters")
        public var manualBatchTuningParameters: Google.VertexAI.GoogleCloudAiplatformV1ManualBatchTuningParameters?
        public var model: String?
        @Named("modelParameters")
        public var modelParameters: JSON?
        @Named("modelVersionId")
        public var modelVersionId: String?
        public var name: String?
        @Named("outputConfig")
        public var outputConfig: Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobOutputConfig?
        @Named("outputInfo")
        public var outputInfo: Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobOutputInfo?
        @Named("partialFailures")
        public var partialFailures: [Google.VertexAI.GoogleRpcStatus]?
        @Named("resourcesConsumed")
        public var resourcesConsumed: Google.VertexAI.GoogleCloudAiplatformV1ResourcesConsumed?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("serviceAccount")
        public var serviceAccount: String?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.Create.State?
        @Named("unmanagedContainerModel")
        public var unmanagedContainerModel: Google.VertexAI.GoogleCloudAiplatformV1UnmanagedContainerModel?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            completionStats: Google.VertexAI.GoogleCloudAiplatformV1CompletionStats? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1BatchDedicatedResources? = nil,
            disableContainerLogging: Bool? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            explanationSpec: Google.VertexAI.GoogleCloudAiplatformV1ExplanationSpec? = nil,
            generateExplanation: Bool? = nil,
            inputConfig: Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobInputConfig? = nil,
            instanceConfig: Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobInstanceConfig? = nil,
            labels: [String: String]? = nil,
            manualBatchTuningParameters: Google.VertexAI.GoogleCloudAiplatformV1ManualBatchTuningParameters? = nil,
            model: String? = nil,
            modelParameters: JSON? = nil,
            modelVersionId: String? = nil,
            name: String? = nil,
            outputConfig: Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobOutputConfig? = nil,
            outputInfo: Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobOutputInfo? = nil,
            partialFailures: [Google.VertexAI.GoogleRpcStatus]? = nil,
            resourcesConsumed: Google.VertexAI.GoogleCloudAiplatformV1ResourcesConsumed? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            serviceAccount: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.Create.State? = nil,
            unmanagedContainerModel: Google.VertexAI.GoogleCloudAiplatformV1UnmanagedContainerModel? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.completionStats = completionStats
            self.createTime = createTime
            self.dedicatedResources = dedicatedResources
            self.disableContainerLogging = disableContainerLogging
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.endTime = endTime
            self.error = error
            self.explanationSpec = explanationSpec
            self.generateExplanation = generateExplanation
            self.inputConfig = inputConfig
            self.instanceConfig = instanceConfig
            self.labels = labels
            self.manualBatchTuningParameters = manualBatchTuningParameters
            self.model = model
            self.modelParameters = modelParameters
            self.modelVersionId = modelVersionId
            self.name = name
            self.outputConfig = outputConfig
            self.outputInfo = outputInfo
            self.partialFailures = partialFailures
            self.resourcesConsumed = resourcesConsumed
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.serviceAccount = serviceAccount
            self.startTime = startTime
            self.state = state
            self.unmanagedContainerModel = unmanagedContainerModel
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.Create.State {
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

extension GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.Create {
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
