import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1RagStoreConfigRagRetrievalConfig: Hashable, Sendable, JSON.Coded {
        public var filter: Google.VertexAI.GenaiVertexV1RagStoreConfigRagRetrievalConfigFilter?
        @Named("hybridSearch")
        public var hybridSearch: Google.VertexAI.GenaiVertexV1RagStoreConfigRagRetrievalConfigHybridSearch?
        public var ranking: Google.VertexAI.GenaiVertexV1RagStoreConfigRagRetrievalConfigRanking?
        @Named("topK")
        public var topK: Int32?

        public init(
            filter: Google.VertexAI.GenaiVertexV1RagStoreConfigRagRetrievalConfigFilter? = nil,
            hybridSearch: Google.VertexAI.GenaiVertexV1RagStoreConfigRagRetrievalConfigHybridSearch? = nil,
            ranking: Google.VertexAI.GenaiVertexV1RagStoreConfigRagRetrievalConfigRanking? = nil,
            topK: Int32? = nil
        ) {
            self.filter = filter
            self.hybridSearch = hybridSearch
            self.ranking = ranking
            self.topK = topK
        }
    }
}
