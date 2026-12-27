public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureViewVertexRagSource: Hashable, Sendable, JSON.Coded {
        @Named("ragCorpusId")
        public var ragCorpusId: Coder::Coder.Text<Int64>?
        public var uri: String?

        public init(ragCorpusId: Coder::Coder.Text<Int64>? = nil, uri: String? = nil) {
            self.ragCorpusId = ragCorpusId
            self.uri = uri
        }
    }
}
