import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1GenerationConfig: Hashable, Sendable, JSON.Coded {
        @Named("maxOutputTokens")
        public var maxOutputTokens: Int32?
        public var seed: Int32?
        @Named("stopSequences")
        public var stopSequences: [String]?
        @Named("structuredSpeechConfig")
        public var structuredSpeechConfig: Google.VertexAI.GenaiVertexV1SpeakerConfig?
        public var temperature: Google.ProtocolBuffers.Floating?
        @Named("thinkingLevel")
        public var thinkingLevel: Google.VertexAI.GenaiVertexV1GenerationConfig.ThinkingLevel?
        @Named("thinkingSummaries")
        public var thinkingSummaries: Google.VertexAI.GenaiVertexV1GenerationConfig.ThinkingSummaries?
        @Named("toolChoiceConfig")
        public var toolChoiceConfig: Google.VertexAI.GenaiVertexV1ToolChoiceConfig?
        @Named("toolChoiceMode")
        public var toolChoiceMode: Google.VertexAI.GenaiVertexV1GenerationConfig.ToolChoiceMode?
        @Named("topP")
        public var topP: Google.ProtocolBuffers.Floating?
        @Named("transcriptionConfig")
        public var transcriptionConfig: Google.VertexAI.GenaiVertexV1TranscriptionConfig?
        @Named("videoConfig")
        public var videoConfig: Google.VertexAI.GenaiVertexV1VideoConfig?

        public init(
            maxOutputTokens: Int32? = nil,
            seed: Int32? = nil,
            stopSequences: [String]? = nil,
            structuredSpeechConfig: Google.VertexAI.GenaiVertexV1SpeakerConfig? = nil,
            temperature: Google.ProtocolBuffers.Floating? = nil,
            thinkingLevel: Google.VertexAI.GenaiVertexV1GenerationConfig.ThinkingLevel? = nil,
            thinkingSummaries: Google.VertexAI.GenaiVertexV1GenerationConfig.ThinkingSummaries? = nil,
            toolChoiceConfig: Google.VertexAI.GenaiVertexV1ToolChoiceConfig? = nil,
            toolChoiceMode: Google.VertexAI.GenaiVertexV1GenerationConfig.ToolChoiceMode? = nil,
            topP: Google.ProtocolBuffers.Floating? = nil,
            transcriptionConfig: Google.VertexAI.GenaiVertexV1TranscriptionConfig? = nil,
            videoConfig: Google.VertexAI.GenaiVertexV1VideoConfig? = nil
        ) {
            self.maxOutputTokens = maxOutputTokens
            self.seed = seed
            self.stopSequences = stopSequences
            self.structuredSpeechConfig = structuredSpeechConfig
            self.temperature = temperature
            self.thinkingLevel = thinkingLevel
            self.thinkingSummaries = thinkingSummaries
            self.toolChoiceConfig = toolChoiceConfig
            self.toolChoiceMode = toolChoiceMode
            self.topP = topP
            self.transcriptionConfig = transcriptionConfig
            self.videoConfig = videoConfig
        }
    }
}

extension Google.VertexAI.GenaiVertexV1GenerationConfig.ThinkingLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "THINKING_LEVEL_UNSPECIFIED": .thinkingLevelUnspecified
            case "THINKING_LEVEL_MINIMAL": .thinkingLevelMinimal
            case "THINKING_LEVEL_LOW": .thinkingLevelLow
            case "THINKING_LEVEL_MEDIUM": .thinkingLevelMedium
            case "THINKING_LEVEL_HIGH": .thinkingLevelHigh
            case "THINKING_LEVEL_XHIGH": .thinkingLevelXhigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .thinkingLevelUnspecified: "THINKING_LEVEL_UNSPECIFIED"
        case .thinkingLevelMinimal: "THINKING_LEVEL_MINIMAL"
        case .thinkingLevelLow: "THINKING_LEVEL_LOW"
        case .thinkingLevelMedium: "THINKING_LEVEL_MEDIUM"
        case .thinkingLevelHigh: "THINKING_LEVEL_HIGH"
        case .thinkingLevelXhigh: "THINKING_LEVEL_XHIGH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1GenerationConfig.ThinkingSummaries {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "THINKING_SUMMARIES_UNSPECIFIED": .thinkingSummariesUnspecified
            case "THINKING_SUMMARIES_AUTO": .thinkingSummariesAuto
            case "THINKING_SUMMARIES_NONE": .thinkingSummariesNone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .thinkingSummariesUnspecified: "THINKING_SUMMARIES_UNSPECIFIED"
        case .thinkingSummariesAuto: "THINKING_SUMMARIES_AUTO"
        case .thinkingSummariesNone: "THINKING_SUMMARIES_NONE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1GenerationConfig.ToolChoiceMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TOOL_CHOICE_TYPE_UNSPECIFIED": .toolChoiceTypeUnspecified
            case "AUTO": .auto
            case "ANY": .any
            case "NONE": .none
            case "VALIDATED": .validated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .toolChoiceTypeUnspecified: "TOOL_CHOICE_TYPE_UNSPECIFIED"
        case .auto: "AUTO"
        case .any: "ANY"
        case .none: "NONE"
        case .validated: "VALIDATED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1GenerationConfig {
    public enum ThinkingLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case thinkingLevelUnspecified
        case thinkingLevelMinimal
        case thinkingLevelLow
        case thinkingLevelMedium
        case thinkingLevelHigh
        case thinkingLevelXhigh
        case other(String)
    }
}

extension Google.VertexAI.GenaiVertexV1GenerationConfig {
    public enum ThinkingSummaries: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case thinkingSummariesUnspecified
        case thinkingSummariesAuto
        case thinkingSummariesNone
        case other(String)
    }
}

extension Google.VertexAI.GenaiVertexV1GenerationConfig {
    public enum ToolChoiceMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toolChoiceTypeUnspecified
        case auto
        case any
        case none
        case validated
        case other(String)
    }
}
