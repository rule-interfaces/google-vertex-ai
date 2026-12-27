import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListModelVersionsResponse: Hashable, Sendable, JSON.Coded {
        public var models: [Google.VertexAI.GoogleCloudAiplatformV1Model]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(models: [Google.VertexAI.GoogleCloudAiplatformV1Model]? = nil, nextPageToken: String? = nil) {
            self.models = models
            self.nextPageToken = nextPageToken
        }
    }
}
