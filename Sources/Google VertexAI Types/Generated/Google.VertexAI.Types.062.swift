import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListFeatureViewsResponse: Hashable, Sendable, JSON.Coded {
        @Named("featureViews")
        public var featureViews: [Google.VertexAI.GoogleCloudAiplatformV1FeatureView]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(featureViews: [Google.VertexAI.GoogleCloudAiplatformV1FeatureView]? = nil, nextPageToken: String? = nil) {
            self.featureViews = featureViews
            self.nextPageToken = nextPageToken
        }
    }
}
