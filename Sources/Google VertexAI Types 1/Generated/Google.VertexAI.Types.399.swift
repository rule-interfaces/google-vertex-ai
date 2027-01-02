public import Coder
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DatasetDistributionDistributionBucket: Hashable, Sendable, JSON.Coded {
        public var count: Coder::Coder.Text<Int64>?
        public var left: Google.ProtocolBuffers.Floating?
        public var right: Google.ProtocolBuffers.Floating?

        public init(count: Coder::Coder.Text<Int64>? = nil, left: Google.ProtocolBuffers.Floating? = nil, right: Google.ProtocolBuffers.Floating? = nil) {
            self.count = count
            self.left = left
            self.right = right
        }
    }
}
