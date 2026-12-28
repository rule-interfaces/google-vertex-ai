public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExecutableCode: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var id: String?
        public var language: Google.VertexAI.GoogleCloudAiplatformV1ExecutableCode.Language?

        public init(code: String? = nil, id: String? = nil, language: Google.VertexAI.GoogleCloudAiplatformV1ExecutableCode.Language? = nil) {
            self.code = code
            self.id = id
            self.language = language
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExecutableCode.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LANGUAGE_UNSPECIFIED": .languageUnspecified
            case "PYTHON": .python
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .languageUnspecified: "LANGUAGE_UNSPECIFIED"
        case .python: "PYTHON"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExecutableCode {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case languageUnspecified
        case python
        case other(String)
    }
}
