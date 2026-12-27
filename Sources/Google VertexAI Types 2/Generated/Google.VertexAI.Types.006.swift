import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EmbedContentResponse: Hashable, Sendable, JSON.Coded {
        public var embedding: Google.VertexAI.GoogleCloudAiplatformV1EmbedContentResponseEmbedding?
        public var truncated: Bool?
        @Named("usageMetadata")
        public var usageMetadata: Google.VertexAI.GoogleCloudAiplatformV1UsageMetadata?

        public init(
            embedding: Google.VertexAI.GoogleCloudAiplatformV1EmbedContentResponseEmbedding? = nil,
            truncated: Bool? = nil,
            usageMetadata: Google.VertexAI.GoogleCloudAiplatformV1UsageMetadata? = nil
        ) {
            self.embedding = embedding
            self.truncated = truncated
            self.usageMetadata = usageMetadata
        }
    }
}
