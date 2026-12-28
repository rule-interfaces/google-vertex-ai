import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationRunDataSource: Hashable, Sendable, JSON.Coded {
        @Named("bigqueryRequestSet")
        public var bigqueryRequestSet: Google.VertexAI.GoogleCloudAiplatformV1BigQueryRequestSet?
        @Named("evaluationSet")
        public var evaluationSet: String?

        public init(bigqueryRequestSet: Google.VertexAI.GoogleCloudAiplatformV1BigQueryRequestSet? = nil, evaluationSet: String? = nil) {
            self.bigqueryRequestSet = bigqueryRequestSet
            self.evaluationSet = evaluationSet
        }
    }
}
