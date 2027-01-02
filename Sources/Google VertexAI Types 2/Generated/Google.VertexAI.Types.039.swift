import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationResults: Hashable, Sendable, JSON.Coded {
        @Named("evaluationSet")
        public var evaluationSet: String?
        @Named("summaryMetrics")
        public var summaryMetrics: Google.VertexAI.GoogleCloudAiplatformV1SummaryMetrics?

        public init(evaluationSet: String? = nil, summaryMetrics: Google.VertexAI.GoogleCloudAiplatformV1SummaryMetrics? = nil) {
            self.evaluationSet = evaluationSet
            self.summaryMetrics = summaryMetrics
        }
    }
}
