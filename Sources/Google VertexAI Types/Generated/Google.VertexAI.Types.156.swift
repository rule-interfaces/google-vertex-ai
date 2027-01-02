public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrainingPipeline: Hashable, Sendable, JSON.Coded {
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
        public var state: Google.VertexAI.GoogleCloudAiplatformV1TrainingPipeline.State?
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
            state: Google.VertexAI.GoogleCloudAiplatformV1TrainingPipeline.State? = nil,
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

extension Google.VertexAI.GoogleCloudAiplatformV1TrainingPipeline.State {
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

extension Google.VertexAI.GoogleCloudAiplatformV1TrainingPipeline {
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
