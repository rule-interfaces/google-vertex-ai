import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudLocationListLocationsResponse: Hashable, Sendable, JSON.Coded {
        public var locations: [Google.VertexAI.GoogleCloudLocationLocation]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(locations: [Google.VertexAI.GoogleCloudLocationLocation]? = nil, nextPageToken: String? = nil) {
            self.locations = locations
            self.nextPageToken = nextPageToken
        }
    }
}
