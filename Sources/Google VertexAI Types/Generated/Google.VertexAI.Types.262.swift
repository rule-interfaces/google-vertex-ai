import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationRunMetricLLMBasedMetricSpec: Hashable, Sendable, JSON.Coded {
        @Named("additionalConfig")
        public var additionalConfig: [String: JSON]?
        @Named("judgeAutoraterConfig")
        public var judgeAutoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfigAutoraterConfig?
        @Named("metricPromptTemplate")
        public var metricPromptTemplate: String?
        @Named("predefinedRubricGenerationSpec")
        public var predefinedRubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricPredefinedMetricSpec?
        @Named("rubricGenerationSpec")
        public var rubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricRubricGenerationSpec?
        @Named("rubricGroupKey")
        public var rubricGroupKey: String?
        @Named("systemInstruction")
        public var systemInstruction: String?

        @inline(never)
        public init(
            additionalConfig: [String: JSON]? = nil,
            judgeAutoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfigAutoraterConfig? = nil,
            metricPromptTemplate: String? = nil,
            predefinedRubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricPredefinedMetricSpec? = nil,
            rubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricRubricGenerationSpec? = nil,
            rubricGroupKey: String? = nil,
            systemInstruction: String? = nil
        ) {
            self.additionalConfig = additionalConfig
            self.judgeAutoraterConfig = judgeAutoraterConfig
            self.metricPromptTemplate = metricPromptTemplate
            self.predefinedRubricGenerationSpec = predefinedRubricGenerationSpec
            self.rubricGenerationSpec = rubricGenerationSpec
            self.rubricGroupKey = rubricGroupKey
            self.systemInstruction = systemInstruction
        }
    }
}
