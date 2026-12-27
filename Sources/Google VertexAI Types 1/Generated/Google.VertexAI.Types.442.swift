public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureNoiseSigmaNoiseSigmaForFeature: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var sigma: Double?

        public init(name: String? = nil, sigma: Double? = nil) {
            self.name = name
            self.sigma = sigma
        }
    }
}
