import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Rubric: Hashable, Sendable, JSON.Coded {
        public var content: Google.VertexAI.GoogleCloudAiplatformV1RubricContent?
        public var importance: Google.VertexAI.GoogleCloudAiplatformV1Rubric.Importance?
        @Named("rubricId")
        public var rubricId: String?
        public var type: String?

        public init(
            content: Google.VertexAI.GoogleCloudAiplatformV1RubricContent? = nil,
            importance: Google.VertexAI.GoogleCloudAiplatformV1Rubric.Importance? = nil,
            rubricId: String? = nil,
            type: String? = nil
        ) {
            self.content = content
            self.importance = importance
            self.rubricId = rubricId
            self.type = type
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Rubric.Importance {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IMPORTANCE_UNSPECIFIED": .importanceUnspecified
            case "HIGH": .high
            case "MEDIUM": .medium
            case "LOW": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .importanceUnspecified: "IMPORTANCE_UNSPECIFIED"
        case .high: "HIGH"
        case .medium: "MEDIUM"
        case .low: "LOW"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Rubric {
    public enum Importance: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case importanceUnspecified
        case high
        case medium
        case low
        case other(String)
    }
}
