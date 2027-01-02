public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AgentStatusSuspensionReason: Hashable, Sendable, JSON.Coded {
        public var reason: Google.VertexAI.GoogleCloudAiplatformV1AgentStatusSuspensionReason.Reason?
        @Named("suspensionTime")
        public var suspensionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(reason: Google.VertexAI.GoogleCloudAiplatformV1AgentStatusSuspensionReason.Reason? = nil, suspensionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.reason = reason
            self.suspensionTime = suspensionTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AgentStatusSuspensionReason.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REASON_UNSPECIFIED": .reasonUnspecified
            case "ABUSE": .abuse
            case "ADMIN": .admin
            case "USER_INITIATED": .userInitiated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reasonUnspecified: "REASON_UNSPECIFIED"
        case .abuse: "ABUSE"
        case .admin: "ADMIN"
        case .userInitiated: "USER_INITIATED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AgentStatusSuspensionReason {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reasonUnspecified
        case abuse
        case admin
        case userInitiated
        case other(String)
    }
}
