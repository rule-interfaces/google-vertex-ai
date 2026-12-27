import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListIndexesResponse: Hashable, Sendable, JSON.Coded {
        public var indexes: [Google.VertexAI.GoogleCloudAiplatformV1Index]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(indexes: [Google.VertexAI.GoogleCloudAiplatformV1Index]? = nil, nextPageToken: String? = nil) {
            self.indexes = indexes
            self.nextPageToken = nextPageToken
        }
    }
}
