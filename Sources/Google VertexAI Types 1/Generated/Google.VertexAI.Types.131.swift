public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeaturestoreMonitoringConfigThresholdConfig: Hashable, Sendable, JSON.Coded {
        public var value: Google.ProtocolBuffers.Floating?

        public init(value: Google.ProtocolBuffers.Floating? = nil) {
            self.value = value
        }
    }
}
