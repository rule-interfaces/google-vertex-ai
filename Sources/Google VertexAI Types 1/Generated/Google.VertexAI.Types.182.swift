import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MeasurementMetric: Hashable, Sendable, JSON.Coded {
        @Named("metricId")
        public var metricId: String?
        public var value: Google.ProtocolBuffers.Floating?

        public init(metricId: String? = nil, value: Google.ProtocolBuffers.Floating? = nil) {
            self.metricId = metricId
            self.value = value
        }
    }
}
