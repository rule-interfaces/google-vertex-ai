import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AutoscalingMetricSpec: Hashable, Sendable, JSON.Coded {
        @Named("metricName")
        public var metricName: String?
        public var target: Int32?

        public init(metricName: String? = nil, target: Int32? = nil) {
            self.metricName = metricName
            self.target = target
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CustomDetectorConfigAnomalyAnalysis: Hashable, Sendable, JSON.Coded {
        public var prompt: String?

        public init(prompt: String? = nil) {
            self.prompt = prompt
        }
    }
}
