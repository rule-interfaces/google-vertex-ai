public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1AntigravityAgentConfig: Hashable, Sendable, JSON.Coded {
        @Named("maxTotalTokens")
        public var maxTotalTokens: Coder::Coder.Text<Int64>?
        public var model: String?

        public init(maxTotalTokens: Coder::Coder.Text<Int64>? = nil, model: String? = nil) {
            self.maxTotalTokens = maxTotalTokens
            self.model = model
        }
    }
}
