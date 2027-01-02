import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureViewDataKey: Hashable, Sendable, JSON.Coded {
        @Named("compositeKey")
        public var compositeKey: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDataKeyCompositeKey?
        public var key: String?

        public init(compositeKey: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDataKeyCompositeKey? = nil, key: String? = nil) {
            self.compositeKey = compositeKey
            self.key = key
        }
    }
}
