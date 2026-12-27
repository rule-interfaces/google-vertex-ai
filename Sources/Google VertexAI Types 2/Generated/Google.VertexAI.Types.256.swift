import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ToolCallRuleParameterDeclaration: Hashable, Sendable, JSON.Coded {
        @Named("elementType")
        public var elementType: Google.VertexAI.GoogleCloudAiplatformV1ToolCallRuleParameterDeclaration.ElementType?
        public var fields: [Google.VertexAI.GoogleCloudAiplatformV1ToolCallRuleParameterDeclaration]?
        public var name: String?
        public var required: Bool?
        public var type: Google.VertexAI.GoogleCloudAiplatformV1ToolCallRuleParameterDeclaration.TypeValue?

        public init(
            elementType: Google.VertexAI.GoogleCloudAiplatformV1ToolCallRuleParameterDeclaration.ElementType? = nil,
            fields: [Google.VertexAI.GoogleCloudAiplatformV1ToolCallRuleParameterDeclaration]? = nil,
            name: String? = nil,
            required: Bool? = nil,
            type: Google.VertexAI.GoogleCloudAiplatformV1ToolCallRuleParameterDeclaration.TypeValue? = nil
        ) {
            self.elementType = elementType
            self.fields = fields
            self.name = name
            self.required = required
            self.type = type
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ToolCallRuleParameterDeclaration.ElementType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "STRING": .string
            case "INT": .int
            case "DOUBLE": .double
            case "BOOL": .bool
            case "TIMESTAMP": .timestamp
            case "LIST": .list
            case "MESSAGE": .message
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .string: "STRING"
        case .int: "INT"
        case .double: "DOUBLE"
        case .bool: "BOOL"
        case .timestamp: "TIMESTAMP"
        case .list: "LIST"
        case .message: "MESSAGE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ToolCallRuleParameterDeclaration.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "STRING": .string
            case "INT": .int
            case "DOUBLE": .double
            case "BOOL": .bool
            case "TIMESTAMP": .timestamp
            case "LIST": .list
            case "MESSAGE": .message
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .string: "STRING"
        case .int: "INT"
        case .double: "DOUBLE"
        case .bool: "BOOL"
        case .timestamp: "TIMESTAMP"
        case .list: "LIST"
        case .message: "MESSAGE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ToolCallRuleParameterDeclaration {
    public enum ElementType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case string
        case int
        case double
        case bool
        case timestamp
        case list
        case message
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ToolCallRuleParameterDeclaration {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case string
        case int
        case double
        case bool
        case timestamp
        case list
        case message
        case other(String)
    }
}
