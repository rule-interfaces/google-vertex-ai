import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagRetrievalConfigRanking: Hashable, Sendable, JSON.Coded {
        @Named("llmRanker")
        public var llmRanker: Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfigRankingLlmRanker?
        @Named("rankService")
        public var rankService: Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfigRankingRankService?

        public init(
            llmRanker: Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfigRankingLlmRanker? = nil,
            rankService: Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfigRankingRankService? = nil
        ) {
            self.llmRanker = llmRanker
            self.rankService = rankService
        }
    }
}
