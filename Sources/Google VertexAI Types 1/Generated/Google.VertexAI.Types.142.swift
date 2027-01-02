public import Coder
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1IndexDatapointSparseEmbedding: Hashable, Sendable, JSON.Coded {
        public var dimensions: [Coder::Coder.Text<Int64>]?
        public var values: [Google.ProtocolBuffers.Floating]?

        public init(dimensions: [Coder::Coder.Text<Int64>]? = nil, values: [Google.ProtocolBuffers.Floating]? = nil) {
            self.dimensions = dimensions
            self.values = values
        }
    }
}
