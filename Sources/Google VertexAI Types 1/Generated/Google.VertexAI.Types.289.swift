public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MetricMetadataScoreRange: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var max: Double?
        public var min: Double?
        public var step: Double?

        public init(description: String? = nil, max: Double? = nil, min: Double? = nil, step: Double? = nil) {
            self.description = description
            self.max = max
            self.min = min
            self.step = step
        }
    }
}
