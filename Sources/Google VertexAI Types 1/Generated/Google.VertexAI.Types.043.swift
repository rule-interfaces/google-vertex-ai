import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RetrieveMemoriesRequestSimilaritySearchParams: Hashable, Sendable, JSON.Coded {
        @Named("searchQuery")
        public var searchQuery: String?
        @Named("topK")
        public var topK: Int32?

        public init(searchQuery: String? = nil, topK: Int32? = nil) {
            self.searchQuery = searchQuery
            self.topK = topK
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RetrieveMemoriesRequestSimpleRetrievalParams: Hashable, Sendable, JSON.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}
