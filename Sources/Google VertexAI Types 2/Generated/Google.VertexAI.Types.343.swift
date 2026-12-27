public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DatasetDistribution: Hashable, Sendable, JSON.Coded {
        public var buckets: [Google.VertexAI.GoogleCloudAiplatformV1DatasetDistributionDistributionBucket]?
        public var max: Double?
        public var mean: Double?
        public var median: Double?
        public var min: Double?
        public var p5: Double?
        public var p95: Double?
        public var sum: Double?

        public init(
            buckets: [Google.VertexAI.GoogleCloudAiplatformV1DatasetDistributionDistributionBucket]? = nil,
            max: Double? = nil,
            mean: Double? = nil,
            median: Double? = nil,
            min: Double? = nil,
            p5: Double? = nil,
            p95: Double? = nil,
            sum: Double? = nil
        ) {
            self.buckets = buckets
            self.max = max
            self.mean = mean
            self.median = median
            self.min = min
            self.p5 = p5
            self.p95 = p95
            self.sum = sum
        }
    }
}
