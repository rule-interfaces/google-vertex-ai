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
    public struct GoogleCloudAiplatformV1EvaluationRun: Hashable, Sendable, JSON.Coded {
        @Named("completionTime")
        public var completionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataSource")
        public var dataSource: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunDataSource?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var error: Google.VertexAI.GoogleRpcStatus?
        @Named("evaluationConfig")
        public var evaluationConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfig?
        @Named("evaluationResults")
        public var evaluationResults: Google.VertexAI.GoogleCloudAiplatformV1EvaluationResults?
        @Named("evaluationSetSnapshot")
        public var evaluationSetSnapshot: String?
        @Named("inferenceConfigs")
        public var inferenceConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunInferenceConfig]?
        public var labels: [String: String]?
        public var metadata: JSON?
        public var name: String?
        @Named("serviceAccount")
        public var serviceAccount: String?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRun.State?

        @inline(never)
        public init(
            completionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataSource: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunDataSource? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            evaluationConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfig? = nil,
            evaluationResults: Google.VertexAI.GoogleCloudAiplatformV1EvaluationResults? = nil,
            evaluationSetSnapshot: String? = nil,
            inferenceConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunInferenceConfig]? = nil,
            labels: [String: String]? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            serviceAccount: String? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRun.State? = nil
        ) {
            self.completionTime = completionTime
            self.createTime = createTime
            self.dataSource = dataSource
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.error = error
            self.evaluationConfig = evaluationConfig
            self.evaluationResults = evaluationResults
            self.evaluationSetSnapshot = evaluationSetSnapshot
            self.inferenceConfigs = inferenceConfigs
            self.labels = labels
            self.metadata = metadata
            self.name = name
            self.serviceAccount = serviceAccount
            self.state = state
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1EvaluationRun.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "PENDING": .pending
            case "RUNNING": .running
            case "SUCCEEDED": .succeeded
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            case "INFERENCE": .inference
            case "GENERATING_RUBRICS": .generatingRubrics
            case "GENERATING_LOSS_CLUSTERS": .generatingLossClusters
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .pending: "PENDING"
        case .running: "RUNNING"
        case .succeeded: "SUCCEEDED"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .inference: "INFERENCE"
        case .generatingRubrics: "GENERATING_RUBRICS"
        case .generatingLossClusters: "GENERATING_LOSS_CLUSTERS"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1EvaluationRun {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case pending
        case running
        case succeeded
        case failed
        case cancelled
        case inference
        case generatingRubrics
        case generatingLossClusters
        case other(String)
    }
}
