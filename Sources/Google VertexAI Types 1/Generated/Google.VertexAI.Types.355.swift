import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagFileChunkingConfigFixedLengthChunking: Hashable, Sendable, JSON.Coded {
        @Named("chunkOverlap")
        public var chunkOverlap: Int32?
        @Named("chunkSize")
        public var chunkSize: Int32?

        public init(chunkOverlap: Int32? = nil, chunkSize: Int32? = nil) {
            self.chunkOverlap = chunkOverlap
            self.chunkSize = chunkSize
        }
    }
}
