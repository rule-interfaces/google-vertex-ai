public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1AllowedTools: Hashable, Sendable, JSON.Coded {
        public var mode: Google.VertexAI.GenaiVertexV1AllowedTools.Mode?
        public var tools: [String]?

        public init(mode: Google.VertexAI.GenaiVertexV1AllowedTools.Mode? = nil, tools: [String]? = nil) {
            self.mode = mode
            self.tools = tools
        }
    }
}

extension Google.VertexAI.GenaiVertexV1AllowedTools.Mode {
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

extension Google.VertexAI.GenaiVertexV1AllowedTools {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toolChoiceTypeUnspecified
        case auto
        case any
        case none
        case validated
        case other(String)
    }
}
