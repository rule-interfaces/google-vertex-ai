public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Measurement: Hashable, Sendable, JSON.Coded {
        @Named("elapsedDuration")
        public var elapsedDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        public var metrics: [Google.VertexAI.GoogleCloudAiplatformV1MeasurementMetric]?
        @Named("stepCount")
        public var stepCount: Coder::Coder.Text<Int64>?

        public init(
            elapsedDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            metrics: [Google.VertexAI.GoogleCloudAiplatformV1MeasurementMetric]? = nil,
            stepCount: Coder::Coder.Text<Int64>? = nil
        ) {
            self.elapsedDuration = elapsedDuration
            self.metrics = metrics
            self.stepCount = stepCount
        }
    }
}
