public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReadFeatureValuesResponseEntityViewData: Hashable, Sendable, JSON.Coded {
        public var value: Google.VertexAI.GoogleCloudAiplatformV1FeatureValue?
        public var values: Google.VertexAI.GoogleCloudAiplatformV1FeatureValueList?

        public init(value: Google.VertexAI.GoogleCloudAiplatformV1FeatureValue? = nil, values: Google.VertexAI.GoogleCloudAiplatformV1FeatureValueList? = nil) {
            self.value = value
            self.values = values
        }
    }
}
