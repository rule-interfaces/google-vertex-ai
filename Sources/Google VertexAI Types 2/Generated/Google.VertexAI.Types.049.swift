import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListFeatureViewSyncsResponse: Hashable, Sendable, JSON.Coded {
        @Named("featureViewSyncs")
        public var featureViewSyncs: [Google.VertexAI.GoogleCloudAiplatformV1FeatureViewSync]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(featureViewSyncs: [Google.VertexAI.GoogleCloudAiplatformV1FeatureViewSync]? = nil, nextPageToken: String? = nil) {
            self.featureViewSyncs = featureViewSyncs
            self.nextPageToken = nextPageToken
        }
    }
}
