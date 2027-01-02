import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1Interaction: Hashable, Sendable, JSON.Coded {
        @Named("agentInteraction")
        public var agentInteraction: Google.VertexAI.GenaiVertexV1AgentInteraction?
        public var content: Google.VertexAI.GenaiVertexV1Content?
        @Named("continuationToken")
        public var continuationToken: IETF.RFC.`4648`.Base64.Bytes?
        public var created: String?
        @Named("envId")
        public var envId: String?
        @Named("environmentId")
        public var environmentId: String?
        public var errors: [Google.VertexAI.GenaiVertexV1Error]?
        public var id: String?
        public var labels: [String: String]?
        @Named("modelInteraction")
        public var modelInteraction: Google.VertexAI.GenaiVertexV1ModelInteraction?
        @Named("previousInteractionId")
        public var previousInteractionId: String?
        @Named("responseFormatList")
        public var responseFormatList: Google.VertexAI.GenaiVertexV1ResponseFormatList?
        @Named("responseFormatSingleton")
        public var responseFormatSingleton: Google.VertexAI.GenaiVertexV1ResponseFormat?
        @Named("safetySettings")
        public var safetySettings: [Google.VertexAI.GenaiVertexV1SafetySetting]?
        @Named("serviceTier")
        public var serviceTier: Google.VertexAI.GenaiVertexV1Interaction.ServiceTier?
        public var status: Google.VertexAI.GenaiVertexV1Interaction.Status?
        @Named("stepList")
        public var stepList: Google.VertexAI.GenaiVertexV1StepList?
        public var steps: [Google.VertexAI.GenaiVertexV1Step]?
        @Named("stringContent")
        public var stringContent: String?
        @Named("systemInstruction")
        public var systemInstruction: String?
        public var tools: [Google.VertexAI.GenaiVertexV1Tool]?
        public var updated: String?
        public var usage: Google.VertexAI.GenaiVertexV1InteractionUsage?

        @inline(never)
        public init(
            agentInteraction: Google.VertexAI.GenaiVertexV1AgentInteraction? = nil,
            content: Google.VertexAI.GenaiVertexV1Content? = nil,
            continuationToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
            created: String? = nil,
            envId: String? = nil,
            environmentId: String? = nil,
            errors: [Google.VertexAI.GenaiVertexV1Error]? = nil,
            id: String? = nil,
            labels: [String: String]? = nil,
            modelInteraction: Google.VertexAI.GenaiVertexV1ModelInteraction? = nil,
            previousInteractionId: String? = nil,
            responseFormatList: Google.VertexAI.GenaiVertexV1ResponseFormatList? = nil,
            responseFormatSingleton: Google.VertexAI.GenaiVertexV1ResponseFormat? = nil,
            safetySettings: [Google.VertexAI.GenaiVertexV1SafetySetting]? = nil,
            serviceTier: Google.VertexAI.GenaiVertexV1Interaction.ServiceTier? = nil,
            status: Google.VertexAI.GenaiVertexV1Interaction.Status? = nil,
            stepList: Google.VertexAI.GenaiVertexV1StepList? = nil,
            steps: [Google.VertexAI.GenaiVertexV1Step]? = nil,
            stringContent: String? = nil,
            systemInstruction: String? = nil,
            tools: [Google.VertexAI.GenaiVertexV1Tool]? = nil,
            updated: String? = nil,
            usage: Google.VertexAI.GenaiVertexV1InteractionUsage? = nil
        ) {
            self.agentInteraction = agentInteraction
            self.content = content
            self.continuationToken = continuationToken
            self.created = created
            self.envId = envId
            self.environmentId = environmentId
            self.errors = errors
            self.id = id
            self.labels = labels
            self.modelInteraction = modelInteraction
            self.previousInteractionId = previousInteractionId
            self.responseFormatList = responseFormatList
            self.responseFormatSingleton = responseFormatSingleton
            self.safetySettings = safetySettings
            self.serviceTier = serviceTier
            self.status = status
            self.stepList = stepList
            self.steps = steps
            self.stringContent = stringContent
            self.systemInstruction = systemInstruction
            self.tools = tools
            self.updated = updated
            self.usage = usage
        }
    }
}

extension Google.VertexAI.GenaiVertexV1Interaction.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVICE_TIER_UNSPECIFIED": .serviceTierUnspecified
            case "SERVICE_TIER_FLEX": .serviceTierFlex
            case "SERVICE_TIER_STANDARD": .serviceTierStandard
            case "SERVICE_TIER_PRIORITY": .serviceTierPriority
            case "SERVICE_TIER_DEFERRED": .serviceTierDeferred
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serviceTierUnspecified: "SERVICE_TIER_UNSPECIFIED"
        case .serviceTierFlex: "SERVICE_TIER_FLEX"
        case .serviceTierStandard: "SERVICE_TIER_STANDARD"
        case .serviceTierPriority: "SERVICE_TIER_PRIORITY"
        case .serviceTierDeferred: "SERVICE_TIER_DEFERRED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1Interaction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNSPECIFIED": .unspecified
            case "IN_PROGRESS": .inProgress
            case "REQUIRES_ACTION": .requiresAction
            case "COMPLETED": .completed
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            case "INCOMPLETE": .incomplete
            case "QUEUED": .queued
            case "REQUIRES_CONTINUATION": .requiresContinuation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "UNSPECIFIED"
        case .inProgress: "IN_PROGRESS"
        case .requiresAction: "REQUIRES_ACTION"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .incomplete: "INCOMPLETE"
        case .queued: "QUEUED"
        case .requiresContinuation: "REQUIRES_CONTINUATION"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1Interaction {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serviceTierUnspecified
        case serviceTierFlex
        case serviceTierStandard
        case serviceTierPriority
        case serviceTierDeferred
        case other(String)
    }
}

extension Google.VertexAI.GenaiVertexV1Interaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case inProgress
        case requiresAction
        case completed
        case failed
        case cancelled
        case incomplete
        case queued
        case requiresContinuation
        case other(String)
    }
}
