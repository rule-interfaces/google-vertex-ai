public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SupervisedTuningDatasetDistributionDatasetBucket: Hashable, Sendable, JSON.Coded {
        public var count: Double?
        public var left: Double?
        public var right: Double?

        public init(count: Double? = nil, left: Double? = nil, right: Double? = nil) {
            self.count = count
            self.left = left
            self.right = right
        }
    }
}
