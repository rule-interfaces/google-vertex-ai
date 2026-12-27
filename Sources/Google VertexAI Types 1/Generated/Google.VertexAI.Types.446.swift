public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1RagStoreConfigRagRetrievalConfigHybridSearch: Hashable, Sendable, JSON.Coded {
        public var alpha: Double?

        public init(alpha: Double? = nil) {
            self.alpha = alpha
        }
    }
}
