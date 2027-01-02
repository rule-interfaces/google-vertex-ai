public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpecRange: Hashable, Sendable, JSON.Coded {
        public var high: Google.ProtocolBuffers.Floating?
        public var low: Google.ProtocolBuffers.Floating?

        public init(high: Google.ProtocolBuffers.Floating? = nil, low: Google.ProtocolBuffers.Floating? = nil) {
            self.high = high
            self.low = low
        }
    }
}
