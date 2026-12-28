import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListFeatureOnlineStoresResponse: Hashable, Sendable, JSON.Coded {
        @Named("featureOnlineStores")
        public var featureOnlineStores: [Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStore]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(featureOnlineStores: [Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStore]? = nil, nextPageToken: String? = nil) {
            self.featureOnlineStores = featureOnlineStores
            self.nextPageToken = nextPageToken
        }
    }
}
