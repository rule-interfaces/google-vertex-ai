import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListEvaluationItemsResponse: Hashable, Sendable, JSON.Coded {
        @Named("evaluationItems")
        public var evaluationItems: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationItem]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(evaluationItems: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationItem]? = nil, nextPageToken: String? = nil) {
            self.evaluationItems = evaluationItems
            self.nextPageToken = nextPageToken
        }
    }
}
