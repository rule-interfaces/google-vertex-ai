public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ThresholdConfig: Hashable, Sendable, JSON.Coded {
        public var value: Google.ProtocolBuffers.Floating?

        public init(value: Google.ProtocolBuffers.Floating? = nil) {
            self.value = value
        }
    }
}
