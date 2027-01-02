import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagRetrievalConfig: Hashable, Sendable, JSON.Coded {
        public var filter: Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfigFilter?
        public var ranking: Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfigRanking?
        @Named("topK")
        public var topK: Int32?

        public init(
            filter: Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfigFilter? = nil,
            ranking: Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfigRanking? = nil,
            topK: Int32? = nil
        ) {
            self.filter = filter
            self.ranking = ranking
            self.topK = topK
        }
    }
}
