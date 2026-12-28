import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReadFeatureValuesResponseHeader: Hashable, Sendable, JSON.Coded {
        @Named("entityType")
        public var entityType: String?
        @Named("featureDescriptors")
        public var featureDescriptors: [Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponseFeatureDescriptor]?

        public init(entityType: String? = nil, featureDescriptors: [Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponseFeatureDescriptor]? = nil) {
            self.entityType = entityType
            self.featureDescriptors = featureDescriptors
        }
    }
}
