import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagEmbeddingModelConfigVertexPredictionEndpoint: Hashable, Sendable, JSON.Coded {
        public var endpoint: String?
        public var model: String?
        @Named("modelVersionId")
        public var modelVersionId: String?

        public init(endpoint: String? = nil, model: String? = nil, modelVersionId: String? = nil) {
            self.endpoint = endpoint
            self.model = model
            self.modelVersionId = modelVersionId
        }
    }
}
