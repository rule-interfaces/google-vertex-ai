public import Coder
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DatasetDistributionDistributionBucket: Hashable, Sendable, JSON.Coded {
        public var count: Coder::Coder.Text<Int64>?
        public var left: Double?
        public var right: Double?

        public init(count: Coder::Coder.Text<Int64>? = nil, left: Double? = nil, right: Double? = nil) {
            self.count = count
            self.left = left
            self.right = right
        }
    }
}
