import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1WriteFeatureValuesPayload: Hashable, Sendable, JSON.Coded {
        @Named("entityId")
        public var entityId: String?
        @Named("featureValues")
        public var featureValues: [String: Google.VertexAI.GoogleCloudAiplatformV1FeatureValue]?

        public init(entityId: String? = nil, featureValues: [String: Google.VertexAI.GoogleCloudAiplatformV1FeatureValue]? = nil) {
            self.entityId = entityId
            self.featureValues = featureValues
        }
    }
}
