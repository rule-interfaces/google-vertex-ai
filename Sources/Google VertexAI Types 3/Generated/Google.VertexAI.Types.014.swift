import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagVectorDbConfig: Hashable, Sendable, JSON.Coded {
        @Named("apiAuth")
        public var apiAuth: Google.VertexAI.GoogleCloudAiplatformV1ApiAuth?
        public var pinecone: Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfigPinecone?
        @Named("ragEmbeddingModelConfig")
        public var ragEmbeddingModelConfig: Google.VertexAI.GoogleCloudAiplatformV1RagEmbeddingModelConfig?
        @Named("ragManagedDb")
        public var ragManagedDb: Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfigRagManagedDb?
        @Named("vertexVectorSearch")
        public var vertexVectorSearch: Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfigVertexVectorSearch?

        public init(
            apiAuth: Google.VertexAI.GoogleCloudAiplatformV1ApiAuth? = nil,
            pinecone: Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfigPinecone? = nil,
            ragEmbeddingModelConfig: Google.VertexAI.GoogleCloudAiplatformV1RagEmbeddingModelConfig? = nil,
            ragManagedDb: Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfigRagManagedDb? = nil,
            vertexVectorSearch: Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfigVertexVectorSearch? = nil
        ) {
            self.apiAuth = apiAuth
            self.pinecone = pinecone
            self.ragEmbeddingModelConfig = ragEmbeddingModelConfig
            self.ragManagedDb = ragManagedDb
            self.vertexVectorSearch = vertexVectorSearch
        }
    }
}
