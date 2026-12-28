import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MetricSource: Hashable, Sendable, JSON.Coded {
        public var metric: Google.VertexAI.Indirect<Google.VertexAI.GoogleCloudAiplatformV1Metric>?
        @Named("metricResourceName")
        public var metricResourceName: String?

        public init(metric: Google.VertexAI.Indirect<Google.VertexAI.GoogleCloudAiplatformV1Metric>? = nil, metricResourceName: String? = nil) {
            self.metric = metric
            self.metricResourceName = metricResourceName
        }
    }
}
