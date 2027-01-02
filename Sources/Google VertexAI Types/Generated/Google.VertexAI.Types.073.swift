import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListFeaturestoresResponse: Hashable, Sendable, JSON.Coded {
        public var featurestores: [Google.VertexAI.GoogleCloudAiplatformV1Featurestore]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(featurestores: [Google.VertexAI.GoogleCloudAiplatformV1Featurestore]? = nil, nextPageToken: String? = nil) {
            self.featurestores = featurestores
            self.nextPageToken = nextPageToken
        }
    }
}
