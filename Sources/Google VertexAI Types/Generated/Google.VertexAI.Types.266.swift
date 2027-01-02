import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationRunMetricRubricBasedMetricSpec: Hashable, Sendable, JSON.Coded {
        @Named("inlineRubrics")
        public var inlineRubrics: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricRubricBasedMetricSpecRepeatedRubrics?
        @Named("judgeAutoraterConfig")
        public var judgeAutoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfigAutoraterConfig?
        @Named("metricPromptTemplate")
        public var metricPromptTemplate: String?
        @Named("rubricGenerationSpec")
        public var rubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricRubricGenerationSpec?
        @Named("rubricGroupKey")
        public var rubricGroupKey: String?

        @inline(never)
        public init(
            inlineRubrics: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricRubricBasedMetricSpecRepeatedRubrics? = nil,
            judgeAutoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfigAutoraterConfig? = nil,
            metricPromptTemplate: String? = nil,
            rubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricRubricGenerationSpec? = nil,
            rubricGroupKey: String? = nil
        ) {
            self.inlineRubrics = inlineRubrics
            self.judgeAutoraterConfig = judgeAutoraterConfig
            self.metricPromptTemplate = metricPromptTemplate
            self.rubricGenerationSpec = rubricGenerationSpec
            self.rubricGroupKey = rubricGroupKey
        }
    }
}
