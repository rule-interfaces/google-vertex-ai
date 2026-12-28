import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BatchReadFeatureValuesRequestEntityTypeSpec: Hashable, Sendable, JSON.Coded {
        @Named("entityTypeId")
        public var entityTypeId: String?
        @Named("featureSelector")
        public var featureSelector: Google.VertexAI.GoogleCloudAiplatformV1FeatureSelector?
        public var settings: [Google.VertexAI.GoogleCloudAiplatformV1DestinationFeatureSetting]?

        public init(
            entityTypeId: String? = nil,
            featureSelector: Google.VertexAI.GoogleCloudAiplatformV1FeatureSelector? = nil,
            settings: [Google.VertexAI.GoogleCloudAiplatformV1DestinationFeatureSetting]? = nil
        ) {
            self.entityTypeId = entityTypeId
            self.featureSelector = featureSelector
            self.settings = settings
        }
    }
}
