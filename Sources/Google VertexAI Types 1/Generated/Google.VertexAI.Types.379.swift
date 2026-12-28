import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1AudioDelta: Hashable, Sendable, JSON.Coded {
        public var channels: Int32?
        public var data: IETF.RFC.`4648`.Base64.Bytes?
        @Named("mimeType")
        public var mimeType: Google.VertexAI.GenaiVertexV1AudioDelta.MimeType?
        @Named("sampleRate")
        public var sampleRate: Int32?
        public var uri: String?

        public init(
            channels: Int32? = nil,
            data: IETF.RFC.`4648`.Base64.Bytes? = nil,
            mimeType: Google.VertexAI.GenaiVertexV1AudioDelta.MimeType? = nil,
            sampleRate: Int32? = nil,
            uri: String? = nil
        ) {
            self.channels = channels
            self.data = data
            self.mimeType = mimeType
            self.sampleRate = sampleRate
            self.uri = uri
        }
    }
}

extension Google.VertexAI.GenaiVertexV1AudioDelta.MimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "TYPE_WAV": .typeWav
            case "TYPE_MP3": .typeMp3
            case "TYPE_AIFF": .typeAiff
            case "TYPE_AAC": .typeAac
            case "TYPE_OGG": .typeOgg
            case "TYPE_FLAC": .typeFlac
            case "TYPE_MPEG": .typeMpeg
            case "TYPE_M4A": .typeM4a
            case "TYPE_L16": .typeL16
            case "TYPE_OPUS": .typeOpus
            case "TYPE_ALAW": .typeAlaw
            case "TYPE_MULAW": .typeMulaw
            case "TYPE_WEBM": .typeWebm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .typeWav: "TYPE_WAV"
        case .typeMp3: "TYPE_MP3"
        case .typeAiff: "TYPE_AIFF"
        case .typeAac: "TYPE_AAC"
        case .typeOgg: "TYPE_OGG"
        case .typeFlac: "TYPE_FLAC"
        case .typeMpeg: "TYPE_MPEG"
        case .typeM4a: "TYPE_M4A"
        case .typeL16: "TYPE_L16"
        case .typeOpus: "TYPE_OPUS"
        case .typeAlaw: "TYPE_ALAW"
        case .typeMulaw: "TYPE_MULAW"
        case .typeWebm: "TYPE_WEBM"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1AudioDelta {
    public enum MimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case typeWav
        case typeMp3
        case typeAiff
        case typeAac
        case typeOgg
        case typeFlac
        case typeMpeg
        case typeM4a
        case typeL16
        case typeOpus
        case typeAlaw
        case typeMulaw
        case typeWebm
        case other(String)
    }
}
