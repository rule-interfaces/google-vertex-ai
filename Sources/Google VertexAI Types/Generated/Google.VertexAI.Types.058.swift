import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CreateFeatureRequest: Hashable, Sendable, JSON.Coded {
        public var feature: Google.VertexAI.GoogleCloudAiplatformV1Feature?
        @Named("featureId")
        public var featureId: String?
        public var parent: String?

        public init(feature: Google.VertexAI.GoogleCloudAiplatformV1Feature? = nil, featureId: String? = nil, parent: String? = nil) {
            self.feature = feature
            self.featureId = featureId
            self.parent = parent
        }
    }
}
