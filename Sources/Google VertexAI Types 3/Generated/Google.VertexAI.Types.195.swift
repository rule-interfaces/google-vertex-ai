import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1DocumentContent: Hashable, Sendable, JSON.Coded {
        public var data: IETF.RFC.`4648`.Base64.Bytes?
        @Named("mimeTypeString")
        public var mimeTypeString: String?
        @Named("processingConfig")
        public var processingConfig: Google.VertexAI.GenaiVertexV1DocumentContentDocumentMediaProcessing?
        @Named("processingType")
        public var processingType: Google.VertexAI.GenaiVertexV1DocumentContent.ProcessingType?
        public var resolution: Google.VertexAI.GenaiVertexV1DocumentContent.Resolution?
        public var uri: String?

        public init(
            data: IETF.RFC.`4648`.Base64.Bytes? = nil,
            mimeTypeString: String? = nil,
            processingConfig: Google.VertexAI.GenaiVertexV1DocumentContentDocumentMediaProcessing? = nil,
            processingType: Google.VertexAI.GenaiVertexV1DocumentContent.ProcessingType? = nil,
            resolution: Google.VertexAI.GenaiVertexV1DocumentContent.Resolution? = nil,
            uri: String? = nil
        ) {
            self.data = data
            self.mimeTypeString = mimeTypeString
            self.processingConfig = processingConfig
            self.processingType = processingType
            self.resolution = resolution
            self.uri = uri
        }
    }
}

extension Google.VertexAI.GenaiVertexV1DocumentContent.ProcessingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROCESSING_UNSPECIFIED": .processingUnspecified
            case "STATIC": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processingUnspecified: "PROCESSING_UNSPECIFIED"
        case .`static`: "STATIC"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1DocumentContent.Resolution {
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

extension Google.VertexAI.GenaiVertexV1DocumentContent {
    public enum ProcessingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processingUnspecified
        case `static`
        case other(String)
    }
}

extension Google.VertexAI.GenaiVertexV1DocumentContent {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mediaResolutionUnspecified
        case low
        case medium
        case high
        case ultraHigh
        case other(String)
    }
}
