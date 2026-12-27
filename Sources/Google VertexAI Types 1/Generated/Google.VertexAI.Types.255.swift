import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AudioResponseFormat: Hashable, Sendable, JSON.Coded {
        @Named("bitRate")
        public var bitRate: Int32?
        public var delivery: Google.VertexAI.GoogleCloudAiplatformV1AudioResponseFormat.Delivery?
        @Named("mimeType")
        public var mimeType: Google.VertexAI.GoogleCloudAiplatformV1AudioResponseFormat.MimeType?
        @Named("sampleRate")
        public var sampleRate: Int32?

        public init(
            bitRate: Int32? = nil,
            delivery: Google.VertexAI.GoogleCloudAiplatformV1AudioResponseFormat.Delivery? = nil,
            mimeType: Google.VertexAI.GoogleCloudAiplatformV1AudioResponseFormat.MimeType? = nil,
            sampleRate: Int32? = nil
        ) {
            self.bitRate = bitRate
            self.delivery = delivery
            self.mimeType = mimeType
            self.sampleRate = sampleRate
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AudioResponseFormat.Delivery {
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

extension Google.VertexAI.GoogleCloudAiplatformV1AudioResponseFormat.MimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MIME_TYPE_UNSPECIFIED": .mimeTypeUnspecified
            case "AUDIO_MP3": .audioMp3
            case "AUDIO_OGG_OPUS": .audioOggOpus
            case "AUDIO_L16": .audioL16
            case "AUDIO_WAV": .audioWav
            case "AUDIO_ALAW": .audioAlaw
            case "AUDIO_MULAW": .audioMulaw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mimeTypeUnspecified: "MIME_TYPE_UNSPECIFIED"
        case .audioMp3: "AUDIO_MP3"
        case .audioOggOpus: "AUDIO_OGG_OPUS"
        case .audioL16: "AUDIO_L16"
        case .audioWav: "AUDIO_WAV"
        case .audioAlaw: "AUDIO_ALAW"
        case .audioMulaw: "AUDIO_MULAW"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AudioResponseFormat {
    public enum Delivery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deliveryUnspecified
        case inline
        case uri
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AudioResponseFormat {
    public enum MimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mimeTypeUnspecified
        case audioMp3
        case audioOggOpus
        case audioL16
        case audioWav
        case audioAlaw
        case audioMulaw
        case other(String)
    }
}
