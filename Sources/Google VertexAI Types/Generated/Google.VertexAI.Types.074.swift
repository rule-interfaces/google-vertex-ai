import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SearchFeaturesResponse: Hashable, Sendable, JSON.Coded {
        public var features: [Google.VertexAI.GoogleCloudAiplatformV1Feature]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(features: [Google.VertexAI.GoogleCloudAiplatformV1Feature]? = nil, nextPageToken: String? = nil) {
            self.features = features
            self.nextPageToken = nextPageToken
        }
    }
}
