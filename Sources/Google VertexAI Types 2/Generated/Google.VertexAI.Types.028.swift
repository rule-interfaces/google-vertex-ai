import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListSavedQueriesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("savedQueries")
        public var savedQueries: [Google.VertexAI.GoogleCloudAiplatformV1SavedQuery]?

        public init(nextPageToken: String? = nil, savedQueries: [Google.VertexAI.GoogleCloudAiplatformV1SavedQuery]? = nil) {
            self.nextPageToken = nextPageToken
            self.savedQueries = savedQueries
        }
    }
}
