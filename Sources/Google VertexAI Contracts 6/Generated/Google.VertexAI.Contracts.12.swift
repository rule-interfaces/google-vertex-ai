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

extension GoogleVertexAIContracts6.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrainingPipelines: TrainingPipelines.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations { get }
            func cancel(projectId: String, locationId: String, trainingPipelineId: String, _ request: JSON) async throws(Google.VertexAI.Failure)
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListTrainingPipelinesResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.CreateQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TrainingPipeline
            func get(
                projectId: String,
                locationId: String,
                trainingPipelineId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TrainingPipeline
            func delete(
                projectId: String,
                locationId: String,
                trainingPipelineId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines: HTTP.Interface {}

extension GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "trainingPipelines"
        HTTP.Segment.Value<String>(ending: ":cancel")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "trainingPipelines"
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "trainingPipelines"
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.Create.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "trainingPipelines"
        \.trainingPipelineId
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "trainingPipelines"
        \.trainingPipelineId
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines {
    public enum Request {}
}

extension GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request {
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

extension GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request {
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
        @Named("inputDataConfig")
        public var inputDataConfig: Google.VertexAI.GoogleCloudAiplatformV1InputDataConfig?
        public var labels: [String: String]?
        @Named("modelId")
        public var modelId: String?
        @Named("modelToUpload")
        public var modelToUpload: Google.VertexAI.GoogleCloudAiplatformV1Model?
        public var name: String?
        @Named("parentModel")
        public var parentModel: String?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.Create.State?
        @Named("trainingTaskDefinition")
        public var trainingTaskDefinition: String?
        @Named("trainingTaskInputs")
        public var trainingTaskInputs: JSON?
        @Named("trainingTaskMetadata")
        public var trainingTaskMetadata: JSON?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            inputDataConfig: Google.VertexAI.GoogleCloudAiplatformV1InputDataConfig? = nil,
            labels: [String: String]? = nil,
            modelId: String? = nil,
            modelToUpload: Google.VertexAI.GoogleCloudAiplatformV1Model? = nil,
            name: String? = nil,
            parentModel: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.Create.State? = nil,
            trainingTaskDefinition: String? = nil,
            trainingTaskInputs: JSON? = nil,
            trainingTaskMetadata: JSON? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.endTime = endTime
            self.error = error
            self.inputDataConfig = inputDataConfig
            self.labels = labels
            self.modelId = modelId
            self.modelToUpload = modelToUpload
            self.name = name
            self.parentModel = parentModel
            self.startTime = startTime
            self.state = state
            self.trainingTaskDefinition = trainingTaskDefinition
            self.trainingTaskInputs = trainingTaskInputs
            self.trainingTaskMetadata = trainingTaskMetadata
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PIPELINE_STATE_UNSPECIFIED": .pipelineStateUnspecified
            case "PIPELINE_STATE_QUEUED": .pipelineStateQueued
            case "PIPELINE_STATE_PENDING": .pipelineStatePending
            case "PIPELINE_STATE_RUNNING": .pipelineStateRunning
            case "PIPELINE_STATE_SUCCEEDED": .pipelineStateSucceeded
            case "PIPELINE_STATE_FAILED": .pipelineStateFailed
            case "PIPELINE_STATE_CANCELLING": .pipelineStateCancelling
            case "PIPELINE_STATE_CANCELLED": .pipelineStateCancelled
            case "PIPELINE_STATE_PAUSED": .pipelineStatePaused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pipelineStateUnspecified: "PIPELINE_STATE_UNSPECIFIED"
        case .pipelineStateQueued: "PIPELINE_STATE_QUEUED"
        case .pipelineStatePending: "PIPELINE_STATE_PENDING"
        case .pipelineStateRunning: "PIPELINE_STATE_RUNNING"
        case .pipelineStateSucceeded: "PIPELINE_STATE_SUCCEEDED"
        case .pipelineStateFailed: "PIPELINE_STATE_FAILED"
        case .pipelineStateCancelling: "PIPELINE_STATE_CANCELLING"
        case .pipelineStateCancelled: "PIPELINE_STATE_CANCELLED"
        case .pipelineStatePaused: "PIPELINE_STATE_PAUSED"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pipelineStateUnspecified
        case pipelineStateQueued
        case pipelineStatePending
        case pipelineStateRunning
        case pipelineStateSucceeded
        case pipelineStateFailed
        case pipelineStateCancelling
        case pipelineStateCancelled
        case pipelineStatePaused
        case other(String)
    }
}
