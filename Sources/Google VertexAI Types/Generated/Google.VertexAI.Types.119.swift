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
    public struct GoogleCloudAiplatformV1OnlineEvaluator: Hashable, Sendable, JSON.Coded {
        @Named("agentResource")
        public var agentResource: String?
        @Named("cloudObservability")
        public var cloudObservability: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservability?
        public var config: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorConfig?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("metricSources")
        public var metricSources: [Google.VertexAI.GoogleCloudAiplatformV1MetricSource]?
        public var name: String?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluator.State?
        @Named("stateDetails")
        public var stateDetails: [Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorStateDetails]?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            agentResource: String? = nil,
            cloudObservability: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservability? = nil,
            config: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorConfig? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            metricSources: [Google.VertexAI.GoogleCloudAiplatformV1MetricSource]? = nil,
            name: String? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluator.State? = nil,
            stateDetails: [Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorStateDetails]? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.agentResource = agentResource
            self.cloudObservability = cloudObservability
            self.config = config
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.metricSources = metricSources
            self.name = name
            self.state = state
            self.stateDetails = stateDetails
            self.updateTime = updateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluator.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "SUSPENDED": .suspended
            case "FAILED": .failed
            case "WARNING": .warning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .suspended: "SUSPENDED"
        case .failed: "FAILED"
        case .warning: "WARNING"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluator {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case suspended
        case failed
        case warning
        case other(String)
    }
}
