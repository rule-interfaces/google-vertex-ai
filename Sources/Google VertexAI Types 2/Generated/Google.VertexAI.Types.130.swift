import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListTensorboardRunsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("tensorboardRuns")
        public var tensorboardRuns: [Google.VertexAI.GoogleCloudAiplatformV1TensorboardRun]?

        public init(nextPageToken: String? = nil, tensorboardRuns: [Google.VertexAI.GoogleCloudAiplatformV1TensorboardRun]? = nil) {
            self.nextPageToken = nextPageToken
            self.tensorboardRuns = tensorboardRuns
        }
    }
}
