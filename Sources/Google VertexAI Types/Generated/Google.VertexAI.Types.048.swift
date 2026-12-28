import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListEvaluationMetricsResponse: Hashable, Sendable, JSON.Coded {
        @Named("evaluationMetrics")
        public var evaluationMetrics: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationMetric]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(evaluationMetrics: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationMetric]? = nil, nextPageToken: String? = nil) {
            self.evaluationMetrics = evaluationMetrics
            self.nextPageToken = nextPageToken
        }
    }
}
