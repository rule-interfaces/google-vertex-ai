public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AudioTranscriptionWordInfo: Hashable, Sendable, JSON.Coded {
        @Named("endOffset")
        public var endOffset: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("startOffset")
        public var startOffset: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        public var word: String?

        public init(endOffset: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, startOffset: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, word: String? = nil) {
            self.endOffset = endOffset
            self.startOffset = startOffset
            self.word = word
        }
    }
}
