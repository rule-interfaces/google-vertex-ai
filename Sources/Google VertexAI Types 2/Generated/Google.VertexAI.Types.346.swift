public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DatasetDistribution: Hashable, Sendable, JSON.Coded {
        public var buckets: [Google.VertexAI.GoogleCloudAiplatformV1DatasetDistributionDistributionBucket]?
        public var max: Google.ProtocolBuffers.Floating?
        public var mean: Google.ProtocolBuffers.Floating?
        public var median: Google.ProtocolBuffers.Floating?
        public var min: Google.ProtocolBuffers.Floating?
        public var p5: Google.ProtocolBuffers.Floating?
        public var p95: Google.ProtocolBuffers.Floating?
        public var sum: Google.ProtocolBuffers.Floating?

        public init(
            buckets: [Google.VertexAI.GoogleCloudAiplatformV1DatasetDistributionDistributionBucket]? = nil,
            max: Google.ProtocolBuffers.Floating? = nil,
            mean: Google.ProtocolBuffers.Floating? = nil,
            median: Google.ProtocolBuffers.Floating? = nil,
            min: Google.ProtocolBuffers.Floating? = nil,
            p5: Google.ProtocolBuffers.Floating? = nil,
            p95: Google.ProtocolBuffers.Floating? = nil,
            sum: Google.ProtocolBuffers.Floating? = nil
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
