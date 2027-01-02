import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListMemoriesResponse: Hashable, Sendable, JSON.Coded {
        public var memories: [Google.VertexAI.GoogleCloudAiplatformV1Memory]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(memories: [Google.VertexAI.GoogleCloudAiplatformV1Memory]? = nil, nextPageToken: String? = nil) {
            self.memories = memories
            self.nextPageToken = nextPageToken
        }
    }
}
