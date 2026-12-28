import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListContextsResponse: Hashable, Sendable, JSON.Coded {
        public var contexts: [Google.VertexAI.GoogleCloudAiplatformV1Context]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(contexts: [Google.VertexAI.GoogleCloudAiplatformV1Context]? = nil, nextPageToken: String? = nil) {
            self.contexts = contexts
            self.nextPageToken = nextPageToken
        }
    }
}
