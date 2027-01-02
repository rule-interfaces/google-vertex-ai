public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CodeExecutionCallStepCodeExecutionCallStepArguments: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var language: Google.VertexAI.GenaiVertexV1CodeExecutionCallStepCodeExecutionCallStepArguments.Language?

        public init(code: String? = nil, language: Google.VertexAI.GenaiVertexV1CodeExecutionCallStepCodeExecutionCallStepArguments.Language? = nil) {
            self.code = code
            self.language = language
        }
    }
}

extension Google.VertexAI.GenaiVertexV1CodeExecutionCallStepCodeExecutionCallStepArguments.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LANGUAGE_UNSPECIFIED": .languageUnspecified
            case "PYTHON": .python
            case "BASH": .bash
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .languageUnspecified: "LANGUAGE_UNSPECIFIED"
        case .python: "PYTHON"
        case .bash: "BASH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1CodeExecutionCallStepCodeExecutionCallStepArguments {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case languageUnspecified
        case python
        case bash
        case other(String)
    }
}
