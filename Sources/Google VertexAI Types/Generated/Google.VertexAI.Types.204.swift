import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationRubricConfig: Hashable, Sendable, JSON.Coded {
        @Named("predefinedRubricGenerationSpec")
        public var predefinedRubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricPredefinedMetricSpec?
        @Named("rubricGenerationSpec")
        public var rubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricRubricGenerationSpec?
        @Named("rubricGroupKey")
        public var rubricGroupKey: String?

        @inline(never)
        public init(
            predefinedRubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricPredefinedMetricSpec? = nil,
            rubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricRubricGenerationSpec? = nil,
            rubricGroupKey: String? = nil
        ) {
            self.predefinedRubricGenerationSpec = predefinedRubricGenerationSpec
            self.rubricGenerationSpec = rubricGenerationSpec
            self.rubricGroupKey = rubricGroupKey
        }
    }
}
