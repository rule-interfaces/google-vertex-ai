import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListEndpointsResponse: Hashable, Sendable, JSON.Coded {
        public var endpoints: [Google.VertexAI.GoogleCloudAiplatformV1Endpoint]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(endpoints: [Google.VertexAI.GoogleCloudAiplatformV1Endpoint]? = nil, nextPageToken: String? = nil) {
            self.endpoints = endpoints
            self.nextPageToken = nextPageToken
        }
    }
}
