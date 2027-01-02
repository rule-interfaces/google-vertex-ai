import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AgentResource: Hashable, Sendable, JSON.Coded {
        public var agent: String?
        @Named("agentFramework")
        public var agentFramework: Google.VertexAI.GoogleCloudAiplatformV1AgentResource.AgentFramework?
        @Named("agentType")
        public var agentType: Google.VertexAI.GoogleCloudAiplatformV1AgentResource.AgentType?
        public var location: String?

        public init(
            agent: String? = nil,
            agentFramework: Google.VertexAI.GoogleCloudAiplatformV1AgentResource.AgentFramework? = nil,
            agentType: Google.VertexAI.GoogleCloudAiplatformV1AgentResource.AgentType? = nil,
            location: String? = nil
        ) {
            self.agent = agent
            self.agentFramework = agentFramework
            self.agentType = agentType
            self.location = location
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AgentResource.AgentFramework {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AGENT_FRAMEWORK_UNSPECIFIED": .agentFrameworkUnspecified
            case "ADK": .adk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agentFrameworkUnspecified: "AGENT_FRAMEWORK_UNSPECIFIED"
        case .adk: "ADK"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AgentResource.AgentType {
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

extension Google.VertexAI.GoogleCloudAiplatformV1AgentResource {
    public enum AgentFramework: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agentFrameworkUnspecified
        case adk
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AgentResource {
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
