import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListDataItemsResponse: Hashable, Sendable, JSON.Coded {
        @Named("dataItems")
        public var dataItems: [Google.VertexAI.GoogleCloudAiplatformV1DataItem]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(dataItems: [Google.VertexAI.GoogleCloudAiplatformV1DataItem]? = nil, nextPageToken: String? = nil) {
            self.dataItems = dataItems
            self.nextPageToken = nextPageToken
        }
    }
}
