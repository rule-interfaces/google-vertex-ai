import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListSessionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var sessions: [Google.VertexAI.GoogleCloudAiplatformV1Session]?

        public init(nextPageToken: String? = nil, sessions: [Google.VertexAI.GoogleCloudAiplatformV1Session]? = nil) {
            self.nextPageToken = nextPageToken
            self.sessions = sessions
        }
    }
}
