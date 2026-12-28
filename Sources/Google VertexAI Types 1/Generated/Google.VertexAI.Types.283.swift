import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SpeculativeDecodingSpecNgramSpeculation: Hashable, Sendable, JSON.Coded {
        @Named("ngramSize")
        public var ngramSize: Int32?

        public init(ngramSize: Int32? = nil) {
            self.ngramSize = ngramSize
        }
    }
}
