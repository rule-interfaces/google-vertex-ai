public import Coder
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1IndexDatapointSparseEmbedding: Hashable, Sendable, JSON.Coded {
        public var dimensions: [Coder::Coder.Text<Int64>]?
        public var values: [Double]?

        public init(dimensions: [Coder::Coder.Text<Int64>]? = nil, values: [Double]? = nil) {
            self.dimensions = dimensions
            self.values = values
        }
    }
}
