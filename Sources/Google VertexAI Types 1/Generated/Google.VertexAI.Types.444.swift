public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1RagStoreConfigRagRetrievalConfigHybridSearch: Hashable, Sendable, JSON.Coded {
        public var alpha: Google.ProtocolBuffers.Floating?

        public init(alpha: Google.ProtocolBuffers.Floating? = nil) {
            self.alpha = alpha
        }
    }
}
