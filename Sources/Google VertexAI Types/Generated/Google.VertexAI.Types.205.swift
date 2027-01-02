import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationRunMetric: Hashable, Sendable, JSON.Coded {
        @Named("computationBasedMetricSpec")
        public var computationBasedMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricComputationBasedMetricSpec?
        @Named("llmBasedMetricSpec")
        public var llmBasedMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricLLMBasedMetricSpec?
        public var metric: String?
        @Named("metricConfig")
        public var metricConfig: Google.VertexAI.Indirect<Google.VertexAI.GoogleCloudAiplatformV1Metric>?
        @Named("metricResourceName")
        public var metricResourceName: String?
        @Named("predefinedMetricSpec")
        public var predefinedMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricPredefinedMetricSpec?
        @Named("rubricBasedMetricSpec")
        public var rubricBasedMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricRubricBasedMetricSpec?

        @inline(never)
        public init(
            computationBasedMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricComputationBasedMetricSpec? = nil,
            llmBasedMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricLLMBasedMetricSpec? = nil,
            metric: String? = nil,
            metricConfig: Google.VertexAI.Indirect<Google.VertexAI.GoogleCloudAiplatformV1Metric>? = nil,
            metricResourceName: String? = nil,
            predefinedMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricPredefinedMetricSpec? = nil,
            rubricBasedMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricRubricBasedMetricSpec? = nil
        ) {
            self.computationBasedMetricSpec = computationBasedMetricSpec
            self.llmBasedMetricSpec = llmBasedMetricSpec
            self.metric = metric
            self.metricConfig = metricConfig
            self.metricResourceName = metricResourceName
            self.predefinedMetricSpec = predefinedMetricSpec
            self.rubricBasedMetricSpec = rubricBasedMetricSpec
        }
    }
}
