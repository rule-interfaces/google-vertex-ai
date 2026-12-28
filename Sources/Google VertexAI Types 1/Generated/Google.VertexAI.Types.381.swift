import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ImageDelta: Hashable, Sendable, JSON.Coded {
        public var data: IETF.RFC.`4648`.Base64.Bytes?
        @Named("mimeType")
        public var mimeType: Google.VertexAI.GenaiVertexV1ImageDelta.MimeType?
        public var resolution: Google.VertexAI.GenaiVertexV1ImageDelta.Resolution?
        public var uri: String?

        public init(
            data: IETF.RFC.`4648`.Base64.Bytes? = nil,
            mimeType: Google.VertexAI.GenaiVertexV1ImageDelta.MimeType? = nil,
            resolution: Google.VertexAI.GenaiVertexV1ImageDelta.Resolution? = nil,
            uri: String? = nil
        ) {
            self.data = data
            self.mimeType = mimeType
            self.resolution = resolution
            self.uri = uri
        }
    }
}

extension Google.VertexAI.GenaiVertexV1ImageDelta.MimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "TYPE_PNG": .typePng
            case "TYPE_JPEG": .typeJpeg
            case "TYPE_WEBP": .typeWebp
            case "TYPE_HEIC": .typeHeic
            case "TYPE_HEIF": .typeHeif
            case "TYPE_GIF": .typeGif
            case "TYPE_BMP": .typeBmp
            case "TYPE_TIFF": .typeTiff
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .typePng: "TYPE_PNG"
        case .typeJpeg: "TYPE_JPEG"
        case .typeWebp: "TYPE_WEBP"
        case .typeHeic: "TYPE_HEIC"
        case .typeHeif: "TYPE_HEIF"
        case .typeGif: "TYPE_GIF"
        case .typeBmp: "TYPE_BMP"
        case .typeTiff: "TYPE_TIFF"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1ImageDelta.Resolution {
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

extension Google.VertexAI.GenaiVertexV1ImageDelta {
    public enum MimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case typePng
        case typeJpeg
        case typeWebp
        case typeHeic
        case typeHeif
        case typeGif
        case typeBmp
        case typeTiff
        case other(String)
    }
}

extension Google.VertexAI.GenaiVertexV1ImageDelta {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mediaResolutionUnspecified
        case low
        case medium
        case high
        case ultraHigh
        case other(String)
    }
}
