import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BatchEmbedContentsResponse: Hashable, Sendable, JSON.Coded {
        public var embeddings: [Google.VertexAI.GoogleCloudAiplatformV1BatchEmbedContentsResponseEmbedding]?
        @Named("usageMetadata")
        public var usageMetadata: Google.VertexAI.GoogleCloudAiplatformV1UsageMetadata?

        public init(embeddings: [Google.VertexAI.GoogleCloudAiplatformV1BatchEmbedContentsResponseEmbedding]? = nil, usageMetadata: Google.VertexAI.GoogleCloudAiplatformV1UsageMetadata? = nil) {
            self.embeddings = embeddings
            self.usageMetadata = usageMetadata
        }
    }
}
