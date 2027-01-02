import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListEvaluationSetsResponse: Hashable, Sendable, JSON.Coded {
        @Named("evaluationSets")
        public var evaluationSets: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationSet]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(evaluationSets: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationSet]? = nil, nextPageToken: String? = nil) {
            self.evaluationSets = evaluationSets
            self.nextPageToken = nextPageToken
        }
    }
}
