import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1RagStoreConfigRagRetrievalConfigRanking: Hashable, Sendable, JSON.Coded {
        @Named("rankService")
        public var rankService: Google.VertexAI.GenaiVertexV1RagStoreConfigRagRetrievalConfigRankingRankService?

        public init(rankService: Google.VertexAI.GenaiVertexV1RagStoreConfigRagRetrievalConfigRankingRankService? = nil) {
            self.rankService = rankService
        }
    }
}
