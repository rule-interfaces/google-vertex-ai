public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AgentStatus: Hashable, Sendable, JSON.Coded {
        @Named("deleteTime")
        public var deleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1AgentStatus.State?
        @Named("suspensionReason")
        public var suspensionReason: Google.VertexAI.GoogleCloudAiplatformV1AgentStatusSuspensionReason?

        public init(
            deleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1AgentStatus.State? = nil,
            suspensionReason: Google.VertexAI.GoogleCloudAiplatformV1AgentStatusSuspensionReason? = nil
        ) {
            self.deleteTime = deleteTime
            self.state = state
            self.suspensionReason = suspensionReason
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AgentStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "SUSPENDED": .suspended
            case "ARCHIVED": .archived
            case "DELETED": .deleted
            case "PROVISIONING": .provisioning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .suspended: "SUSPENDED"
        case .archived: "ARCHIVED"
        case .deleted: "DELETED"
        case .provisioning: "PROVISIONING"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AgentStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case suspended
        case archived
        case deleted
        case provisioning
        case other(String)
    }
}
