import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1AudioResponseFormat: Hashable, Sendable, JSON.Coded {
        @Named("bitRate")
        public var bitRate: Int32?
        public var delivery: Google.VertexAI.GenaiVertexV1AudioResponseFormat.Delivery?
        @Named("mimeType")
        public var mimeType: Google.VertexAI.GenaiVertexV1AudioResponseFormat.MimeType?
        @Named("sampleRate")
        public var sampleRate: Int32?

        public init(
            bitRate: Int32? = nil,
            delivery: Google.VertexAI.GenaiVertexV1AudioResponseFormat.Delivery? = nil,
            mimeType: Google.VertexAI.GenaiVertexV1AudioResponseFormat.MimeType? = nil,
            sampleRate: Int32? = nil
        ) {
            self.bitRate = bitRate
            self.delivery = delivery
            self.mimeType = mimeType
            self.sampleRate = sampleRate
        }
    }
}

extension Google.VertexAI.GenaiVertexV1AudioResponseFormat.Delivery {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELIVERY_UNSPECIFIED": .deliveryUnspecified
            case "INLINE": .inline
            case "URI": .uri
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deliveryUnspecified: "DELIVERY_UNSPECIFIED"
        case .inline: "INLINE"
        case .uri: "URI"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1AudioResponseFormat.MimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "TYPE_MP3": .typeMp3
            case "TYPE_OGG_OPUS": .typeOggOpus
            case "TYPE_L16": .typeL16
            case "TYPE_WAV": .typeWav
            case "TYPE_ALAW": .typeAlaw
            case "TYPE_MULAW": .typeMulaw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .typeMp3: "TYPE_MP3"
        case .typeOggOpus: "TYPE_OGG_OPUS"
        case .typeL16: "TYPE_L16"
        case .typeWav: "TYPE_WAV"
        case .typeAlaw: "TYPE_ALAW"
        case .typeMulaw: "TYPE_MULAW"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1AudioResponseFormat {
    public enum Delivery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deliveryUnspecified
        case inline
        case uri
        case other(String)
    }
}

extension Google.VertexAI.GenaiVertexV1AudioResponseFormat {
    public enum MimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case typeMp3
        case typeOggOpus
        case typeL16
        case typeWav
        case typeAlaw
        case typeMulaw
        case other(String)
    }
}
