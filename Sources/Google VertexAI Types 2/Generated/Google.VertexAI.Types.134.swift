import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListTensorboardsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var tensorboards: [Google.VertexAI.GoogleCloudAiplatformV1Tensorboard]?

        public init(nextPageToken: String? = nil, tensorboards: [Google.VertexAI.GoogleCloudAiplatformV1Tensorboard]? = nil) {
            self.nextPageToken = nextPageToken
            self.tensorboards = tensorboards
        }
    }
}
