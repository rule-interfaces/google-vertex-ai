import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1LLMBasedMetricSpec: Hashable, Sendable, JSON.Coded {
        @Named("additionalConfig")
        public var additionalConfig: [String: JSON]?
        @Named("judgeAutoraterConfig")
        public var judgeAutoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1AutoraterConfig?
        @Named("metricPromptTemplate")
        public var metricPromptTemplate: String?
        @Named("predefinedRubricGenerationSpec")
        public var predefinedRubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1PredefinedMetricSpec?
        @Named("resultParserConfig")
        public var resultParserConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationParserConfig?
        @Named("rubricGenerationSpec")
        public var rubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1RubricGenerationSpec?
        @Named("rubricGroupKey")
        public var rubricGroupKey: String?
        @Named("systemInstruction")
        public var systemInstruction: String?

        @inline(never)
        public init(
            additionalConfig: [String: JSON]? = nil,
            judgeAutoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1AutoraterConfig? = nil,
            metricPromptTemplate: String? = nil,
            predefinedRubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1PredefinedMetricSpec? = nil,
            resultParserConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationParserConfig? = nil,
            rubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1RubricGenerationSpec? = nil,
            rubricGroupKey: String? = nil,
            systemInstruction: String? = nil
        ) {
            self.additionalConfig = additionalConfig
            self.judgeAutoraterConfig = judgeAutoraterConfig
            self.metricPromptTemplate = metricPromptTemplate
            self.predefinedRubricGenerationSpec = predefinedRubricGenerationSpec
            self.resultParserConfig = resultParserConfig
            self.rubricGenerationSpec = rubricGenerationSpec
            self.rubricGroupKey = rubricGroupKey
            self.systemInstruction = systemInstruction
        }
    }
}
