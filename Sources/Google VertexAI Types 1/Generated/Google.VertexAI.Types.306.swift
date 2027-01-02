import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1DeepResearchAgentConfig: Hashable, Sendable, JSON.Coded {
        @Named("collaborativePlanning")
        public var collaborativePlanning: Bool?
        @Named("enableBigqueryTool")
        public var enableBigqueryTool: Bool?
        @Named("thinkingSummaries")
        public var thinkingSummaries: Google.VertexAI.GenaiVertexV1DeepResearchAgentConfig.ThinkingSummaries?
        public var visualization: Google.VertexAI.GenaiVertexV1DeepResearchAgentConfig.Visualization?

        public init(
            collaborativePlanning: Bool? = nil,
            enableBigqueryTool: Bool? = nil,
            thinkingSummaries: Google.VertexAI.GenaiVertexV1DeepResearchAgentConfig.ThinkingSummaries? = nil,
            visualization: Google.VertexAI.GenaiVertexV1DeepResearchAgentConfig.Visualization? = nil
        ) {
            self.collaborativePlanning = collaborativePlanning
            self.enableBigqueryTool = enableBigqueryTool
            self.thinkingSummaries = thinkingSummaries
            self.visualization = visualization
        }
    }
}

extension Google.VertexAI.GenaiVertexV1DeepResearchAgentConfig.ThinkingSummaries {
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

extension Google.VertexAI.GenaiVertexV1DeepResearchAgentConfig.Visualization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNSPECIFIED": .unspecified
            case "OFF": .off
            case "AUTO": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "UNSPECIFIED"
        case .off: "OFF"
        case .auto: "AUTO"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1DeepResearchAgentConfig {
    public enum ThinkingSummaries: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case thinkingSummariesUnspecified
        case thinkingSummariesAuto
        case thinkingSummariesNone
        case other(String)
    }
}

extension Google.VertexAI.GenaiVertexV1DeepResearchAgentConfig {
    public enum Visualization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case off
        case auto
        case other(String)
    }
}
