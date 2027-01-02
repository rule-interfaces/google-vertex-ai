import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1VideoDelta: Hashable, Sendable, JSON.Coded {
        public var data: IETF.RFC.`4648`.Base64.Bytes?
        @Named("mimeType")
        public var mimeType: Google.VertexAI.GenaiVertexV1VideoDelta.MimeType?
        public var resolution: Google.VertexAI.GenaiVertexV1VideoDelta.Resolution?
        public var uri: String?

        public init(
            data: IETF.RFC.`4648`.Base64.Bytes? = nil,
            mimeType: Google.VertexAI.GenaiVertexV1VideoDelta.MimeType? = nil,
            resolution: Google.VertexAI.GenaiVertexV1VideoDelta.Resolution? = nil,
            uri: String? = nil
        ) {
            self.data = data
            self.mimeType = mimeType
            self.resolution = resolution
            self.uri = uri
        }
    }
}

extension Google.VertexAI.GenaiVertexV1VideoDelta.MimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "TYPE_MP4": .typeMp4
            case "TYPE_MPEG": .typeMpeg
            case "TYPE_MPG": .typeMpg
            case "TYPE_MOV": .typeMov
            case "TYPE_AVI": .typeAvi
            case "TYPE_X_FLV": .typeXFlv
            case "TYPE_WEBM": .typeWebm
            case "TYPE_WMV": .typeWmv
            case "TYPE_3GPP": .type3Gpp
            case "TYPE_JPEG2000": .typeJpeg2000
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .typeMp4: "TYPE_MP4"
        case .typeMpeg: "TYPE_MPEG"
        case .typeMpg: "TYPE_MPG"
        case .typeMov: "TYPE_MOV"
        case .typeAvi: "TYPE_AVI"
        case .typeXFlv: "TYPE_X_FLV"
        case .typeWebm: "TYPE_WEBM"
        case .typeWmv: "TYPE_WMV"
        case .type3Gpp: "TYPE_3GPP"
        case .typeJpeg2000: "TYPE_JPEG2000"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1VideoDelta.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MEDIA_RESOLUTION_UNSPECIFIED": .mediaResolutionUnspecified
            case "LOW": .low
            case "MEDIUM": .medium
            case "HIGH": .high
            case "ULTRA_HIGH": .ultraHigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mediaResolutionUnspecified: "MEDIA_RESOLUTION_UNSPECIFIED"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .high: "HIGH"
        case .ultraHigh: "ULTRA_HIGH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1VideoDelta {
    public enum MimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case typeMp4
        case typeMpeg
        case typeMpg
        case typeMov
        case typeAvi
        case typeXFlv
        case typeWebm
        case typeWmv
        case type3Gpp
        case typeJpeg2000
        case other(String)
    }
}

extension Google.VertexAI.GenaiVertexV1VideoDelta {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mediaResolutionUnspecified
        case low
        case medium
        case high
        case ultraHigh
        case other(String)
    }
}
