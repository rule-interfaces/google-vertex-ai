public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpecRange: Hashable, Sendable, JSON.Coded {
        public var high: Double?
        public var low: Double?

        public init(high: Double? = nil, low: Double? = nil) {
            self.high = high
            self.low = low
        }
    }
}
