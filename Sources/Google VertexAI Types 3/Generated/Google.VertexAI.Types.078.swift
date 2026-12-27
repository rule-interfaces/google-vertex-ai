import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListIndexEndpointsResponse: Hashable, Sendable, JSON.Coded {
        @Named("indexEndpoints")
        public var indexEndpoints: [Google.VertexAI.GoogleCloudAiplatformV1IndexEndpoint]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(indexEndpoints: [Google.VertexAI.GoogleCloudAiplatformV1IndexEndpoint]? = nil, nextPageToken: String? = nil) {
            self.indexEndpoints = indexEndpoints
            self.nextPageToken = nextPageToken
        }
    }
}
