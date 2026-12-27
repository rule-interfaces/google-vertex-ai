public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationRunMetricRubricBasedMetricSpecRepeatedRubrics: Hashable, Sendable, JSON.Coded {
        public var rubrics: [Google.VertexAI.GoogleCloudAiplatformV1Rubric]?

        public init(rubrics: [Google.VertexAI.GoogleCloudAiplatformV1Rubric]? = nil) {
            self.rubrics = rubrics
        }
    }
}
