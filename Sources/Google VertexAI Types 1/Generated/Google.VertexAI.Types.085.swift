import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1OutputFieldSpec: Hashable, Sendable, JSON.Coded {
        @Named("fieldName")
        public var fieldName: String?
        @Named("fieldType")
        public var fieldType: Google.VertexAI.GoogleCloudAiplatformV1OutputFieldSpec.FieldType?
        public var guidance: String?

        public init(fieldName: String? = nil, fieldType: Google.VertexAI.GoogleCloudAiplatformV1OutputFieldSpec.FieldType? = nil, guidance: String? = nil) {
            self.fieldName = fieldName
            self.fieldType = fieldType
            self.guidance = guidance
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1OutputFieldSpec.FieldType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIELD_TYPE_UNSPECIFIED": .fieldTypeUnspecified
            case "CONTENT": .content
            case "TEXT": .text
            case "IMAGE": .image
            case "AUDIO": .audio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fieldTypeUnspecified: "FIELD_TYPE_UNSPECIFIED"
        case .content: "CONTENT"
        case .text: "TEXT"
        case .image: "IMAGE"
        case .audio: "AUDIO"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1OutputFieldSpec {
    public enum FieldType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fieldTypeUnspecified
        case content
        case text
        case image
        case audio
        case other(String)
    }
}
