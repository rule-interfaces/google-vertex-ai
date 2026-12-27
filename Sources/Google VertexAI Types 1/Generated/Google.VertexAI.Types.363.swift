public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1WordInfo: Hashable, Sendable, JSON.Coded {
        @Named("endOffset")
        public var endOffset: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("languageCode")
        public var languageCode: String?
        public var speaker: String?
        @Named("startOffset")
        public var startOffset: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        public var text: String?

        public init(
            endOffset: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            languageCode: String? = nil,
            speaker: String? = nil,
            startOffset: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            text: String? = nil
        ) {
            self.endOffset = endOffset
            self.languageCode = languageCode
            self.speaker = speaker
            self.startOffset = startOffset
            self.text = text
        }
    }
}
