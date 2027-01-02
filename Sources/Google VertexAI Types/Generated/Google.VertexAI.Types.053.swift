import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationRunEvaluationConfig: Hashable, Sendable, JSON.Coded {
        @Named("allowCrossRegionModel")
        public var allowCrossRegionModel: Bool?
        @Named("autoraterConfig")
        public var autoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfigAutoraterConfig?
        @Named("cloudLoggingConfig")
        public var cloudLoggingConfig: Google.VertexAI.GoogleCloudAiplatformV1CloudLoggingConfig?
        @Named("datasetCustomMetrics")
        public var datasetCustomMetrics: [Google.VertexAI.GoogleCloudAiplatformV1DatasetCustomMetric]?
        @Named("lossAnalysisConfig")
        public var lossAnalysisConfig: [Google.VertexAI.GoogleCloudAiplatformV1LossAnalysisConfig]?
        public var metrics: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetric]?
        @Named("outputConfig")
        public var outputConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfigOutputConfig?
        @Named("promptTemplate")
        public var promptTemplate: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfigPromptTemplate?
        @Named("rubricConfigs")
        public var rubricConfigs: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationRubricConfig]?

        @inline(never)
        public init(
            allowCrossRegionModel: Bool? = nil,
            autoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfigAutoraterConfig? = nil,
            cloudLoggingConfig: Google.VertexAI.GoogleCloudAiplatformV1CloudLoggingConfig? = nil,
            datasetCustomMetrics: [Google.VertexAI.GoogleCloudAiplatformV1DatasetCustomMetric]? = nil,
            lossAnalysisConfig: [Google.VertexAI.GoogleCloudAiplatformV1LossAnalysisConfig]? = nil,
            metrics: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetric]? = nil,
            outputConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfigOutputConfig? = nil,
            promptTemplate: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfigPromptTemplate? = nil,
            rubricConfigs: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationRubricConfig]? = nil
        ) {
            self.allowCrossRegionModel = allowCrossRegionModel
            self.autoraterConfig = autoraterConfig
            self.cloudLoggingConfig = cloudLoggingConfig
            self.datasetCustomMetrics = datasetCustomMetrics
            self.lossAnalysisConfig = lossAnalysisConfig
            self.metrics = metrics
            self.outputConfig = outputConfig
            self.promptTemplate = promptTemplate
            self.rubricConfigs = rubricConfigs
        }
    }
}
