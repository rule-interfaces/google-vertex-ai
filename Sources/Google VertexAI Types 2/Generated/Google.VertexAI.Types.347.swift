public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SupervisedTuningDatasetDistribution: Hashable, Sendable, JSON.Coded {
        @Named("billableSum")
        public var billableSum: Coder::Coder.Text<Int64>?
        public var buckets: [Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningDatasetDistributionDatasetBucket]?
        public var max: Google.ProtocolBuffers.Floating?
        public var mean: Google.ProtocolBuffers.Floating?
        public var median: Google.ProtocolBuffers.Floating?
        public var min: Google.ProtocolBuffers.Floating?
        public var p5: Google.ProtocolBuffers.Floating?
        public var p95: Google.ProtocolBuffers.Floating?
        public var sum: Coder::Coder.Text<Int64>?

        public init(
            billableSum: Coder::Coder.Text<Int64>? = nil,
            buckets: [Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningDatasetDistributionDatasetBucket]? = nil,
            max: Google.ProtocolBuffers.Floating? = nil,
            mean: Google.ProtocolBuffers.Floating? = nil,
            median: Google.ProtocolBuffers.Floating? = nil,
            min: Google.ProtocolBuffers.Floating? = nil,
            p5: Google.ProtocolBuffers.Floating? = nil,
            p95: Google.ProtocolBuffers.Floating? = nil,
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
