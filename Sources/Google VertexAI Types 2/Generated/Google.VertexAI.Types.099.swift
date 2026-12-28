public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MonitoredAgent: Hashable, Sendable, JSON.Coded {
        @Named("agentResource")
        public var agentResource: Google.VertexAI.GoogleCloudAiplatformV1AgentResource?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        public var name: String?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1MonitoredAgent.State?
        @Named("statusMessage")
        public var statusMessage: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            agentResource: Google.VertexAI.GoogleCloudAiplatformV1AgentResource? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            name: String? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1MonitoredAgent.State? = nil,
            statusMessage: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.agentResource = agentResource
            self.createTime = createTime
            self.displayName = displayName
            self.name = name
            self.state = state
            self.statusMessage = statusMessage
            self.updateTime = updateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1MonitoredAgent.State {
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

extension Google.VertexAI.GoogleCloudAiplatformV1MonitoredAgent {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enablementStateUnspecified
        case active
        case enabling
        case disabled
        case other(String)
    }
}
