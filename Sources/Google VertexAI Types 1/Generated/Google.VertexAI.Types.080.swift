import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PredefinedMetricSpec: Hashable, Sendable, JSON.Coded {
        @Named("metricSpecName")
        public var metricSpecName: String?
        @Named("metricSpecParameters")
        public var metricSpecParameters: [String: JSON]?

        public init(metricSpecName: String? = nil, metricSpecParameters: [String: JSON]? = nil) {
            self.metricSpecName = metricSpecName
            self.metricSpecParameters = metricSpecParameters
        }
    }
}
