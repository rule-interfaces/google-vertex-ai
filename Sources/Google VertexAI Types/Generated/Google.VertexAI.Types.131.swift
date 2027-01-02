import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListEventsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("sessionEvents")
        public var sessionEvents: [Google.VertexAI.GoogleCloudAiplatformV1SessionEvent]?

        public init(nextPageToken: String? = nil, sessionEvents: [Google.VertexAI.GoogleCloudAiplatformV1SessionEvent]? = nil) {
            self.nextPageToken = nextPageToken
            self.sessionEvents = sessionEvents
        }
    }
}
