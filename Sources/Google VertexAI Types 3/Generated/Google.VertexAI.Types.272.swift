import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1TextResponseFormat: Hashable, Sendable, JSON.Coded {
        @Named("mimeType")
        public var mimeType: Google.VertexAI.GenaiVertexV1TextResponseFormat.MimeType?
        public var schema: Google.VertexAI.GenaiVertexV1Struct?

        public init(mimeType: Google.VertexAI.GenaiVertexV1TextResponseFormat.MimeType? = nil, schema: Google.VertexAI.GenaiVertexV1Struct? = nil) {
            self.mimeType = mimeType
            self.schema = schema
        }
    }
}

extension Google.VertexAI.GenaiVertexV1TextResponseFormat.MimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "TYPE_APPLICATION_JSON": .typeApplicationJson
            case "TYPE_TEXT_PLAIN": .typeTextPlain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .typeApplicationJson: "TYPE_APPLICATION_JSON"
        case .typeTextPlain: "TYPE_TEXT_PLAIN"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1TextResponseFormat {
    public enum MimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case typeApplicationJson
        case typeTextPlain
        case other(String)
    }
}
