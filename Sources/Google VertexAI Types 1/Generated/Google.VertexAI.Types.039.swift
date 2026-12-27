public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1IndexStats: Hashable, Sendable, JSON.Coded {
        @Named("shardsCount")
        public var shardsCount: Int32?
        @Named("sparseVectorsCount")
        public var sparseVectorsCount: Coder::Coder.Text<Int64>?
        @Named("vectorsCount")
        public var vectorsCount: Coder::Coder.Text<Int64>?

        public init(shardsCount: Int32? = nil, sparseVectorsCount: Coder::Coder.Text<Int64>? = nil, vectorsCount: Coder::Coder.Text<Int64>? = nil) {
            self.shardsCount = shardsCount
            self.sparseVectorsCount = sparseVectorsCount
            self.vectorsCount = vectorsCount
        }
    }
}
