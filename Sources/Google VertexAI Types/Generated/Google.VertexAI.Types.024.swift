import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListCachedContentsResponse: Hashable, Sendable, JSON.Coded {
        @Named("cachedContents")
        public var cachedContents: [Google.VertexAI.GoogleCloudAiplatformV1CachedContent]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(cachedContents: [Google.VertexAI.GoogleCloudAiplatformV1CachedContent]? = nil, nextPageToken: String? = nil) {
            self.cachedContents = cachedContents
            self.nextPageToken = nextPageToken
        }
    }
}
