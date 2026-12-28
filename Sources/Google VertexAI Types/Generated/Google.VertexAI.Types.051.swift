import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListEvaluationRunsResponse: Hashable, Sendable, JSON.Coded {
        @Named("evaluationRuns")
        public var evaluationRuns: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationRun]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(evaluationRuns: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationRun]? = nil, nextPageToken: String? = nil) {
            self.evaluationRuns = evaluationRuns
            self.nextPageToken = nextPageToken
        }
    }
}
