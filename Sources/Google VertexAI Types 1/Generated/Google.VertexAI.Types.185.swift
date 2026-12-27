import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MeasurementMetric: Hashable, Sendable, JSON.Coded {
        @Named("metricId")
        public var metricId: String?
        public var value: Double?

        public init(metricId: String? = nil, value: Double? = nil) {
            self.metricId = metricId
            self.value = value
        }
    }
}
