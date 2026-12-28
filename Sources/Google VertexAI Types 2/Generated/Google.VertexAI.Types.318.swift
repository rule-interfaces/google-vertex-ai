public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FetchFeatureValuesResponseFeatureNameValuePairListFeatureNameValuePair: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var value: Google.VertexAI.GoogleCloudAiplatformV1FeatureValue?

        public init(name: String? = nil, value: Google.VertexAI.GoogleCloudAiplatformV1FeatureValue? = nil) {
            self.name = name
            self.value = value
        }
    }
}
