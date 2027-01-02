public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Schema: Hashable, Sendable, JSON.Coded {
        @Named("additionalProperties")
        public var additionalProperties: JSON?
        @Named("anyOf")
        public var anyOf: [Google.VertexAI.GoogleCloudAiplatformV1Schema]?
        public var `default`: JSON?
        public var defs: [String: Google.VertexAI.GoogleCloudAiplatformV1Schema]?
        public var description: String?
        public var `enum`: [String]?
        public var example: JSON?
        public var format: String?
        public var items: Google.VertexAI.Indirect<Google.VertexAI.GoogleCloudAiplatformV1Schema>?
        @Named("maxItems")
        public var maxItems: Coder::Coder.Text<Int64>?
        @Named("maxLength")
        public var maxLength: Coder::Coder.Text<Int64>?
        @Named("maxProperties")
        public var maxProperties: Coder::Coder.Text<Int64>?
        public var maximum: Google.ProtocolBuffers.Floating?
        @Named("minItems")
        public var minItems: Coder::Coder.Text<Int64>?
        @Named("minLength")
        public var minLength: Coder::Coder.Text<Int64>?
        @Named("minProperties")
        public var minProperties: Coder::Coder.Text<Int64>?
        public var minimum: Google.ProtocolBuffers.Floating?
        public var nullable: Bool?
        public var pattern: String?
        public var properties: [String: Google.VertexAI.GoogleCloudAiplatformV1Schema]?
        @Named("propertyOrdering")
        public var propertyOrdering: [String]?
        public var ref: String?
        public var required: [String]?
        public var title: String?
        public var type: Google.VertexAI.GoogleCloudAiplatformV1Schema.TypeValue?

        public init(
            additionalProperties: JSON? = nil,
            anyOf: [Google.VertexAI.GoogleCloudAiplatformV1Schema]? = nil,
            default: JSON? = nil,
            defs: [String: Google.VertexAI.GoogleCloudAiplatformV1Schema]? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            example: JSON? = nil,
            format: String? = nil,
            items: Google.VertexAI.Indirect<Google.VertexAI.GoogleCloudAiplatformV1Schema>? = nil,
            maxItems: Coder::Coder.Text<Int64>? = nil,
            maxLength: Coder::Coder.Text<Int64>? = nil,
            maxProperties: Coder::Coder.Text<Int64>? = nil,
            maximum: Google.ProtocolBuffers.Floating? = nil,
            minItems: Coder::Coder.Text<Int64>? = nil,
            minLength: Coder::Coder.Text<Int64>? = nil,
            minProperties: Coder::Coder.Text<Int64>? = nil,
            minimum: Google.ProtocolBuffers.Floating? = nil,
            nullable: Bool? = nil,
            pattern: String? = nil,
            properties: [String: Google.VertexAI.GoogleCloudAiplatformV1Schema]? = nil,
            propertyOrdering: [String]? = nil,
            ref: String? = nil,
            required: [String]? = nil,
            title: String? = nil,
            type: Google.VertexAI.GoogleCloudAiplatformV1Schema.TypeValue? = nil
        ) {
            self.additionalProperties = additionalProperties
            self.anyOf = anyOf
            self.`default` = `default`
            self.defs = defs
            self.description = description
            self.`enum` = `enum`
            self.example = example
            self.format = format
            self.items = items
            self.maxItems = maxItems
            self.maxLength = maxLength
            self.maxProperties = maxProperties
            self.maximum = maximum
            self.minItems = minItems
            self.minLength = minLength
            self.minProperties = minProperties
            self.minimum = minimum
            self.nullable = nullable
            self.pattern = pattern
            self.properties = properties
            self.propertyOrdering = propertyOrdering
            self.ref = ref
            self.required = required
            self.title = title
            self.type = type
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Schema.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "STRING": .string
            case "NUMBER": .number
            case "INTEGER": .integer
            case "BOOLEAN": .boolean
            case "ARRAY": .array
            case "OBJECT": .object
            case "NULL": .null
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .string: "STRING"
        case .number: "NUMBER"
        case .integer: "INTEGER"
        case .boolean: "BOOLEAN"
        case .array: "ARRAY"
        case .object: "OBJECT"
        case .null: "NULL"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Schema {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case string
        case number
        case integer
        case boolean
        case array
        case object
        case null
        case other(String)
    }
}
