import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListFeatureGroupsResponse: Hashable, Sendable, JSON.Coded {
        @Named("featureGroups")
        public var featureGroups: [Google.VertexAI.GoogleCloudAiplatformV1FeatureGroup]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(featureGroups: [Google.VertexAI.GoogleCloudAiplatformV1FeatureGroup]? = nil, nextPageToken: String? = nil) {
            self.featureGroups = featureGroups
            self.nextPageToken = nextPageToken
        }
    }
}
