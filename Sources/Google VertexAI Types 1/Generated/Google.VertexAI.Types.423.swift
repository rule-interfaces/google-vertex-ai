import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ReviewSnippet: Hashable, Sendable, JSON.Coded {
        @Named("reviewId")
        public var reviewId: String?
        public var title: String?
        public var url: String?

        public init(reviewId: String? = nil, title: String? = nil, url: String? = nil) {
            self.reviewId = reviewId
            self.title = title
            self.url = url
        }
    }
}
