import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SearchDataItemsResponse: Hashable, Sendable, JSON.Coded {
        @Named("dataItemViews")
        public var dataItemViews: [Google.VertexAI.GoogleCloudAiplatformV1DataItemView]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(dataItemViews: [Google.VertexAI.GoogleCloudAiplatformV1DataItemView]? = nil, nextPageToken: String? = nil) {
            self.dataItemViews = dataItemViews
            self.nextPageToken = nextPageToken
        }
    }
}
