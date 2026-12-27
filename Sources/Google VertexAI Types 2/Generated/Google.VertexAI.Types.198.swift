import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagEmbeddingModelConfig: Hashable, Sendable, JSON.Coded {
        @Named("vertexPredictionEndpoint")
        public var vertexPredictionEndpoint: Google.VertexAI.GoogleCloudAiplatformV1RagEmbeddingModelConfigVertexPredictionEndpoint?

        public init(vertexPredictionEndpoint: Google.VertexAI.GoogleCloudAiplatformV1RagEmbeddingModelConfigVertexPredictionEndpoint? = nil) {
            self.vertexPredictionEndpoint = vertexPredictionEndpoint
        }
    }
}
