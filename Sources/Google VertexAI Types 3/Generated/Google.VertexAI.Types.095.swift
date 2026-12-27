import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListModelEvaluationSlicesResponse: Hashable, Sendable, JSON.Coded {
        @Named("modelEvaluationSlices")
        public var modelEvaluationSlices: [Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSlice]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(modelEvaluationSlices: [Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSlice]? = nil, nextPageToken: String? = nil) {
            self.modelEvaluationSlices = modelEvaluationSlices
            self.nextPageToken = nextPageToken
        }
    }
}
