import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfigSimilaritySearchConfig: Hashable, Sendable, JSON.Coded {
        @Named("embeddingModel")
        public var embeddingModel: String?

        public init(embeddingModel: String? = nil) {
            self.embeddingModel = embeddingModel
        }
    }
}
