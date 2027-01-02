public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1InteractionUsageModalityTokens: Hashable, Sendable, JSON.Coded {
        public var modality: Google.VertexAI.GenaiVertexV1InteractionUsageModalityTokens.Modality?
        public var tokens: Int32?

        public init(modality: Google.VertexAI.GenaiVertexV1InteractionUsageModalityTokens.Modality? = nil, tokens: Int32? = nil) {
            self.modality = modality
            self.tokens = tokens
        }
    }
}

extension Google.VertexAI.GenaiVertexV1InteractionUsageModalityTokens.Modality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RESPONSE_MODALITY_UNSPECIFIED": .responseModalityUnspecified
            case "TEXT": .text
            case "IMAGE": .image
            case "AUDIO": .audio
            case "VIDEO": .video
            case "DOCUMENT": .document
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .responseModalityUnspecified: "RESPONSE_MODALITY_UNSPECIFIED"
        case .text: "TEXT"
        case .image: "IMAGE"
        case .audio: "AUDIO"
        case .video: "VIDEO"
        case .document: "DOCUMENT"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1InteractionUsageModalityTokens {
    public enum Modality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case responseModalityUnspecified
        case text
        case image
        case audio
        case video
        case document
        case other(String)
    }
}
