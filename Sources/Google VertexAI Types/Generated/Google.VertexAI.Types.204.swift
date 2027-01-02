import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationRunEvaluationConfigAutoraterConfig: Hashable, Sendable, JSON.Coded {
        @Named("autoraterModel")
        public var autoraterModel: String?
        @Named("generationConfig")
        public var generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig?
        @Named("sampleCount")
        public var sampleCount: Int32?

        @inline(never)
        public init(autoraterModel: String? = nil, generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil, sampleCount: Int32? = nil) {
            self.autoraterModel = autoraterModel
            self.generationConfig = generationConfig
            self.sampleCount = sampleCount
        }
    }
}
