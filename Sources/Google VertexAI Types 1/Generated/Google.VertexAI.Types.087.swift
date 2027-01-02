import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagVectorDbConfigPinecone: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String?

        public init(indexName: String? = nil) {
            self.indexName = indexName
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagVectorDbConfigVertexVectorSearch: Hashable, Sendable, JSON.Coded {
        public var index: String?
        @Named("indexEndpoint")
        public var indexEndpoint: String?

        public init(index: String? = nil, indexEndpoint: String? = nil) {
            self.index = index
            self.indexEndpoint = indexEndpoint
        }
    }
}
