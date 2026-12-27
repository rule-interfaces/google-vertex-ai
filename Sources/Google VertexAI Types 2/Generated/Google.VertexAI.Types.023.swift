public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DataLabelingJob: Hashable, Sendable, JSON.Coded {
        @Named("activeLearningConfig")
        public var activeLearningConfig: Google.VertexAI.GoogleCloudAiplatformV1ActiveLearningConfig?
        @Named("annotationLabels")
        public var annotationLabels: [String: String]?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("currentSpend")
        public var currentSpend: Google.VertexAI.GoogleTypeMoney?
        public var datasets: [String]?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var error: Google.VertexAI.GoogleRpcStatus?
        public var inputs: JSON?
        @Named("inputsSchemaUri")
        public var inputsSchemaUri: String?
        @Named("instructionUri")
        public var instructionUri: String?
        @Named("labelerCount")
        public var labelerCount: Int32?
        @Named("labelingProgress")
        public var labelingProgress: Int32?
        public var labels: [String: String]?
        public var name: String?
        @Named("specialistPools")
        public var specialistPools: [String]?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1DataLabelingJob.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            activeLearningConfig: Google.VertexAI.GoogleCloudAiplatformV1ActiveLearningConfig? = nil,
            annotationLabels: [String: String]? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currentSpend: Google.VertexAI.GoogleTypeMoney? = nil,
            datasets: [String]? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            inputs: JSON? = nil,
            inputsSchemaUri: String? = nil,
            instructionUri: String? = nil,
            labelerCount: Int32? = nil,
            labelingProgress: Int32? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            specialistPools: [String]? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1DataLabelingJob.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.activeLearningConfig = activeLearningConfig
            self.annotationLabels = annotationLabels
            self.createTime = createTime
            self.currentSpend = currentSpend
            self.datasets = datasets
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.error = error
            self.inputs = inputs
            self.inputsSchemaUri = inputsSchemaUri
            self.instructionUri = instructionUri
            self.labelerCount = labelerCount
            self.labelingProgress = labelingProgress
            self.labels = labels
            self.name = name
            self.specialistPools = specialistPools
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1DataLabelingJob.State {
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

extension Google.VertexAI.GoogleCloudAiplatformV1DataLabelingJob {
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
