public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AnalyzedSession: Hashable, Sendable, JSON.Coded {
        @Named("agentDisplayName")
        public var agentDisplayName: String?
        @Named("agentResourceName")
        public var agentResourceName: String?
        @Named("agentState")
        public var agentState: Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession.AgentState?
        @Named("agentType")
        public var agentType: Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession.AgentType?
        public var assessment: Google.VertexAI.GoogleCloudAiplatformV1Assessment?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("latestAnalyzedTime")
        public var latestAnalyzedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var location: String?
        public var name: String?
        @Named("sessionId")
        public var sessionId: String?
        @Named("sessionState")
        public var sessionState: Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession.SessionState?
        public var severities: [String: Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSessionSeveritySummary]?
        @Named("userId")
        public var userId: String?

        public init(
            agentDisplayName: String? = nil,
            agentResourceName: String? = nil,
            agentState: Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession.AgentState? = nil,
            agentType: Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession.AgentType? = nil,
            assessment: Google.VertexAI.GoogleCloudAiplatformV1Assessment? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            latestAnalyzedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            location: String? = nil,
            name: String? = nil,
            sessionId: String? = nil,
            sessionState: Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession.SessionState? = nil,
            severities: [String: Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSessionSeveritySummary]? = nil,
            userId: String? = nil
        ) {
            self.agentDisplayName = agentDisplayName
            self.agentResourceName = agentResourceName
            self.agentState = agentState
            self.agentType = agentType
            self.assessment = assessment
            self.createTime = createTime
            self.latestAnalyzedTime = latestAnalyzedTime
            self.location = location
            self.name = name
            self.sessionId = sessionId
            self.sessionState = sessionState
            self.severities = severities
            self.userId = userId
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession.AgentState {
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

extension Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession.AgentType {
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

extension Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession.SessionState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SESSION_STATE_UNSPECIFIED": .sessionStateUnspecified
            case "SESSION_STATE_UNANALYZED": .sessionStateUnanalyzed
            case "SESSION_STATE_NOT_FLAGGED": .sessionStateNotFlagged
            case "SESSION_STATE_FLAGGED": .sessionStateFlagged
            case "SESSION_STATE_LLM_UNFLAGGED": .sessionStateLlmUnflagged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sessionStateUnspecified: "SESSION_STATE_UNSPECIFIED"
        case .sessionStateUnanalyzed: "SESSION_STATE_UNANALYZED"
        case .sessionStateNotFlagged: "SESSION_STATE_NOT_FLAGGED"
        case .sessionStateFlagged: "SESSION_STATE_FLAGGED"
        case .sessionStateLlmUnflagged: "SESSION_STATE_LLM_UNFLAGGED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession {
    public enum AgentState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enablementStateUnspecified
        case active
        case enabling
        case disabled
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession {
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

extension Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession {
    public enum SessionState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sessionStateUnspecified
        case sessionStateUnanalyzed
        case sessionStateNotFlagged
        case sessionStateFlagged
        case sessionStateLlmUnflagged
        case other(String)
    }
}
