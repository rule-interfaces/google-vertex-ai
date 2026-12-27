import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GroundingChunkMapsPlaceAnswerSources: Hashable, Sendable, JSON.Coded {
        @Named("reviewSnippets")
        public var reviewSnippets: [Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkMapsPlaceAnswerSourcesReviewSnippet]?

        public init(reviewSnippets: [Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkMapsPlaceAnswerSourcesReviewSnippet]? = nil) {
            self.reviewSnippets = reviewSnippets
        }
    }
}
