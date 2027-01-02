import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TextResponseFormat: Hashable, Sendable, JSON.Coded {
        @Named("mimeType")
        public var mimeType: Google.VertexAI.GoogleCloudAiplatformV1TextResponseFormat.MimeType?
        public var schema: JSON?

        public init(mimeType: Google.VertexAI.GoogleCloudAiplatformV1TextResponseFormat.MimeType? = nil, schema: JSON? = nil) {
            self.mimeType = mimeType
            self.schema = schema
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1TextResponseFormat.MimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MIME_TYPE_UNSPECIFIED": .mimeTypeUnspecified
            case "APPLICATION_JSON": .applicationJson
            case "TEXT_PLAIN": .textPlain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mimeTypeUnspecified: "MIME_TYPE_UNSPECIFIED"
        case .applicationJson: "APPLICATION_JSON"
        case .textPlain: "TEXT_PLAIN"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1TextResponseFormat {
    public enum MimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mimeTypeUnspecified
        case applicationJson
        case textPlain
        case other(String)
    }
}
