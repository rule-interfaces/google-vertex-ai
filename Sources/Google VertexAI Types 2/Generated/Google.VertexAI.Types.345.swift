public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SupervisedTuningDatasetDistribution: Hashable, Sendable, JSON.Coded {
        @Named("billableSum")
        public var billableSum: Coder::Coder.Text<Int64>?
        public var buckets: [Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningDatasetDistributionDatasetBucket]?
        public var max: Double?
        public var mean: Double?
        public var median: Double?
        public var min: Double?
        public var p5: Double?
        public var p95: Double?
        public var sum: Coder::Coder.Text<Int64>?

        public init(
            billableSum: Coder::Coder.Text<Int64>? = nil,
            buckets: [Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningDatasetDistributionDatasetBucket]? = nil,
            max: Double? = nil,
            mean: Double? = nil,
            median: Double? = nil,
            min: Double? = nil,
            p5: Double? = nil,
            p95: Double? = nil,
            sum: Coder::Coder.Text<Int64>? = nil
        ) {
            self.billableSum = billableSum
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
