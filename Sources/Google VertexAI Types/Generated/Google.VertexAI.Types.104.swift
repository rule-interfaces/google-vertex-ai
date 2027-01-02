import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListAnalyzedSessionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("analyzedSessions")
        public var analyzedSessions: [Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession]?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var summary: Google.VertexAI.GoogleCloudAiplatformV1ListAnalyzedSessionsResponseViewSummary?

        public init(
            analyzedSessions: [Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession]? = nil,
            nextPageToken: String? = nil,
            summary: Google.VertexAI.GoogleCloudAiplatformV1ListAnalyzedSessionsResponseViewSummary? = nil
        ) {
            self.analyzedSessions = analyzedSessions
            self.nextPageToken = nextPageToken
            self.summary = summary
        }
    }
}
