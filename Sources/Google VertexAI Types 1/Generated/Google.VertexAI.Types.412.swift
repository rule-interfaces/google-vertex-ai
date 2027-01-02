public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FunctionResponseVideoMetadata: Hashable, Sendable, JSON.Coded {
        @Named("contentLayers")
        public var contentLayers: [Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseVideoMetadata.ContentLayers]?
        @Named("endOffset")
        public var endOffset: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        public var fps: Google.ProtocolBuffers.Floating?
        @Named("startOffset")
        public var startOffset: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(
            contentLayers: [Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseVideoMetadata.ContentLayers]? = nil,
            endOffset: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            fps: Google.ProtocolBuffers.Floating? = nil,
            startOffset: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil
        ) {
            self.contentLayers = contentLayers
            self.endOffset = endOffset
            self.fps = fps
            self.startOffset = startOffset
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseVideoMetadata.ContentLayers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTENT_LAYER_UNSPECIFIED": .contentLayerUnspecified
            case "FRAMES": .frames
            case "AUDIO": .audio
            case "TRANSCRIPT": .transcript
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contentLayerUnspecified: "CONTENT_LAYER_UNSPECIFIED"
        case .frames: "FRAMES"
        case .audio: "AUDIO"
        case .transcript: "TRANSCRIPT"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseVideoMetadata {
    public enum ContentLayers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contentLayerUnspecified
        case frames
        case audio
        case transcript
        case other(String)
    }
}
