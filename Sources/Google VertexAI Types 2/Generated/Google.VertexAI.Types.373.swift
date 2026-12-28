public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureValueList: Hashable, Sendable, JSON.Coded {
        public var values: [Google.VertexAI.GoogleCloudAiplatformV1FeatureValue]?

        public init(values: [Google.VertexAI.GoogleCloudAiplatformV1FeatureValue]? = nil) {
            self.values = values
        }
    }
}
