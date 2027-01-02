import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationConfig: Hashable, Sendable, JSON.Coded {
        @Named("autoraterConfig")
        public var autoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1AutoraterConfig?
        @Named("datasetCustomMetrics")
        public var datasetCustomMetrics: [Google.VertexAI.GoogleCloudAiplatformV1DatasetCustomMetric]?
        @Named("inferenceGenerationConfig")
        public var inferenceGenerationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig?
        public var metrics: [Google.VertexAI.GoogleCloudAiplatformV1Metric]?
        @Named("outputConfig")
        public var outputConfig: Google.VertexAI.GoogleCloudAiplatformV1OutputConfig?

        @inline(never)
        public init(
            autoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1AutoraterConfig? = nil,
            datasetCustomMetrics: [Google.VertexAI.GoogleCloudAiplatformV1DatasetCustomMetric]? = nil,
            inferenceGenerationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
            metrics: [Google.VertexAI.GoogleCloudAiplatformV1Metric]? = nil,
            outputConfig: Google.VertexAI.GoogleCloudAiplatformV1OutputConfig? = nil
        ) {
            self.autoraterConfig = autoraterConfig
            self.datasetCustomMetrics = datasetCustomMetrics
            self.inferenceGenerationConfig = inferenceGenerationConfig
            self.metrics = metrics
            self.outputConfig = outputConfig
        }
    }
}
