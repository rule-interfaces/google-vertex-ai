import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureViewFeatureRegistrySourceFeatureGroup: Hashable, Sendable, JSON.Coded {
        @Named("featureGroupId")
        public var featureGroupId: String?
        @Named("featureIds")
        public var featureIds: [String]?

        public init(featureGroupId: String? = nil, featureIds: [String]? = nil) {
            self.featureGroupId = featureGroupId
            self.featureIds = featureIds
        }
    }
}
