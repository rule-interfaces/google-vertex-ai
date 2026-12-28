import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1AudioContent: Hashable, Sendable, JSON.Coded {
        public var channels: Int32?
        public var data: IETF.RFC.`4648`.Base64.Bytes?
        @Named("mimeTypeString")
        public var mimeTypeString: String?
        @Named("processingConfig")
        public var processingConfig: Google.VertexAI.GenaiVertexV1AudioContentAudioMediaProcessing?
        @Named("processingType")
        public var processingType: Google.VertexAI.GenaiVertexV1AudioContent.ProcessingType?
        @Named("sampleRate")
        public var sampleRate: Int32?
        public var uri: String?

        public init(
            channels: Int32? = nil,
            data: IETF.RFC.`4648`.Base64.Bytes? = nil,
            mimeTypeString: String? = nil,
            processingConfig: Google.VertexAI.GenaiVertexV1AudioContentAudioMediaProcessing? = nil,
            processingType: Google.VertexAI.GenaiVertexV1AudioContent.ProcessingType? = nil,
            sampleRate: Int32? = nil,
            uri: String? = nil
        ) {
            self.channels = channels
            self.data = data
            self.mimeTypeString = mimeTypeString
            self.processingConfig = processingConfig
            self.processingType = processingType
            self.sampleRate = sampleRate
            self.uri = uri
        }
    }
}

extension Google.VertexAI.GenaiVertexV1AudioContent.ProcessingType {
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

extension Google.VertexAI.GenaiVertexV1AudioContent {
    public enum ProcessingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processingUnspecified
        case `static`
        case other(String)
    }
}
