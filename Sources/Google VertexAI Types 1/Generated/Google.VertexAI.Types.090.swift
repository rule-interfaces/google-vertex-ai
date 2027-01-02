import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenerationConfigThinkingConfig: Hashable, Sendable, JSON.Coded {
        @Named("includeThoughts")
        public var includeThoughts: Bool?
        @Named("thinkingBudget")
        public var thinkingBudget: Int32?
        @Named("thinkingLevel")
        public var thinkingLevel: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigThinkingConfig.ThinkingLevel?

        public init(includeThoughts: Bool? = nil, thinkingBudget: Int32? = nil, thinkingLevel: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigThinkingConfig.ThinkingLevel? = nil) {
            self.includeThoughts = includeThoughts
            self.thinkingBudget = thinkingBudget
            self.thinkingLevel = thinkingLevel
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigThinkingConfig.ThinkingLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "THINKING_LEVEL_UNSPECIFIED": .thinkingLevelUnspecified
            case "LOW": .low
            case "MEDIUM": .medium
            case "HIGH": .high
            case "MINIMAL": .minimal
            case "XHIGH": .xhigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .thinkingLevelUnspecified: "THINKING_LEVEL_UNSPECIFIED"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .high: "HIGH"
        case .minimal: "MINIMAL"
        case .xhigh: "XHIGH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigThinkingConfig {
    public enum ThinkingLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case thinkingLevelUnspecified
        case low
        case medium
        case high
        case minimal
        case xhigh
        case other(String)
    }
}
