public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureViewIndexConfigTreeAHConfig: Hashable, Sendable, JSON.Coded {
        @Named("leafNodeEmbeddingCount")
        public var leafNodeEmbeddingCount: Coder::Coder.Text<Int64>?

        public init(leafNodeEmbeddingCount: Coder::Coder.Text<Int64>? = nil) {
            self.leafNodeEmbeddingCount = leafNodeEmbeddingCount
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureViewDataKeyCompositeKey: Hashable, Sendable, JSON.Coded {
        public var parts: [String]?

        public init(parts: [String]? = nil) {
            self.parts = parts
        }
    }
}
