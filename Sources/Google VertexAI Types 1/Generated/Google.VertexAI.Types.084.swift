public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1LossAnalysisConfig: Hashable, Sendable, JSON.Coded {
        public var candidate: String?
        public var metric: String?

        public init(candidate: String? = nil, metric: String? = nil) {
            self.candidate = candidate
            self.metric = metric
        }
    }
}
