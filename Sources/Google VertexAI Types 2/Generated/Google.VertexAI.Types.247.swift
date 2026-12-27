public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponseAgentAggregate: Hashable, Sendable, JSON.Coded {
        @Named("agentDisplayName")
        public var agentDisplayName: String?
        @Named("agentResourceName")
        public var agentResourceName: String?
        @Named("agentStatus")
        public var agentStatus: Google.VertexAI.GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponseAgentAggregate.AgentStatus?
        @Named("agentType")
        public var agentType: Google.VertexAI.GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponseAgentAggregate.AgentType?
        @Named("anomalousSessionsCount")
        public var anomalousSessionsCount: Int32?
        @Named("latestSessionTime")
        public var latestSessionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var location: String?
        @Named("monitoredAgent")
        public var monitoredAgent: String?
        public var severities: [String: Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSessionSeveritySummary]?
        @Named("totalSessionsCount")
        public var totalSessionsCount: Int32?

        public init(
            agentDisplayName: String? = nil,
            agentResourceName: String? = nil,
            agentStatus: Google.VertexAI.GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponseAgentAggregate.AgentStatus? = nil,
            agentType: Google.VertexAI.GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponseAgentAggregate.AgentType? = nil,
            anomalousSessionsCount: Int32? = nil,
            latestSessionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            location: String? = nil,
            monitoredAgent: String? = nil,
            severities: [String: Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSessionSeveritySummary]? = nil,
            totalSessionsCount: Int32? = nil
        ) {
            self.agentDisplayName = agentDisplayName
            self.agentResourceName = agentResourceName
            self.agentStatus = agentStatus
            self.agentType = agentType
            self.anomalousSessionsCount = anomalousSessionsCount
            self.latestSessionTime = latestSessionTime
            self.location = location
            self.monitoredAgent = monitoredAgent
            self.severities = severities
            self.totalSessionsCount = totalSessionsCount
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponseAgentAggregate.AgentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLEMENT_STATE_UNSPECIFIED": .enablementStateUnspecified
            case "ACTIVE": .active
            case "ENABLING": .enabling
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enablementStateUnspecified: "ENABLEMENT_STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .enabling: "ENABLING"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponseAgentAggregate.AgentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AGENT_TYPE_UNSPECIFIED": .agentTypeUnspecified
            case "REASONING_ENGINE": .reasoningEngine
            case "CLOUD_RUN_SERVICE": .cloudRunService
            case "GKE_WORKLOAD": .gkeWorkload
            case "GCE_INSTANCE": .gceInstance
            case "AGENT_TYPE_OTHER": .agentTypeOther
            case "AWS": .aws
            case "AZURE": .azure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agentTypeUnspecified: "AGENT_TYPE_UNSPECIFIED"
        case .reasoningEngine: "REASONING_ENGINE"
        case .cloudRunService: "CLOUD_RUN_SERVICE"
        case .gkeWorkload: "GKE_WORKLOAD"
        case .gceInstance: "GCE_INSTANCE"
        case .agentTypeOther: "AGENT_TYPE_OTHER"
        case .aws: "AWS"
        case .azure: "AZURE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponseAgentAggregate {
    public enum AgentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enablementStateUnspecified
        case active
        case enabling
        case disabled
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponseAgentAggregate {
    public enum AgentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agentTypeUnspecified
        case reasoningEngine
        case cloudRunService
        case gkeWorkload
        case gceInstance
        case agentTypeOther
        case aws
        case azure
        case other(String)
    }
}
