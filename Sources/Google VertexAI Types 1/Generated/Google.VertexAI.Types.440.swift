public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureNoiseSigmaNoiseSigmaForFeature: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var sigma: Google.ProtocolBuffers.Floating?

        public init(name: String? = nil, sigma: Google.ProtocolBuffers.Floating? = nil) {
            self.name = name
            self.sigma = sigma
        }
    }
}
