import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GroundingChunkMapsPlaceAnswerSourcesReviewSnippet: Hashable, Sendable, JSON.Coded {
        @Named("googleMapsUri")
        public var googleMapsUri: String?
        @Named("reviewId")
        public var reviewId: String?
        public var title: String?

        public init(googleMapsUri: String? = nil, reviewId: String? = nil, title: String? = nil) {
            self.googleMapsUri = googleMapsUri
            self.reviewId = reviewId
            self.title = title
        }
    }
}
