import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationRunMetricPredefinedMetricSpec: Hashable, Sendable, JSON.Coded {
        @Named("metricSpecName")
        public var metricSpecName: String?
        public var parameters: [String: JSON]?

        public init(metricSpecName: String? = nil, parameters: [String: JSON]? = nil) {
            self.metricSpecName = metricSpecName
            self.parameters = parameters
        }
    }
}
