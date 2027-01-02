public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MetricMetadataScoreRange: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var max: Google.ProtocolBuffers.Floating?
        public var min: Google.ProtocolBuffers.Floating?
        public var step: Google.ProtocolBuffers.Floating?

        public init(description: String? = nil, max: Google.ProtocolBuffers.Floating? = nil, min: Google.ProtocolBuffers.Floating? = nil, step: Google.ProtocolBuffers.Floating? = nil) {
            self.description = description
            self.max = max
            self.min = min
            self.step = step
        }
    }
}
