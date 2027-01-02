import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListModelEvaluationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("modelEvaluations")
        public var modelEvaluations: [Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluation]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(modelEvaluations: [Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluation]? = nil, nextPageToken: String? = nil) {
            self.modelEvaluations = modelEvaluations
            self.nextPageToken = nextPageToken
        }
    }
}
