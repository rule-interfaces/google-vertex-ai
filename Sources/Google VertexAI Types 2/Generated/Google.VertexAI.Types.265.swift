import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagChunk: Hashable, Sendable, JSON.Coded {
        @Named("chunkId")
        public var chunkId: String?
        @Named("fileId")
        public var fileId: String?
        @Named("pageSpan")
        public var pageSpan: Google.VertexAI.GoogleCloudAiplatformV1RagChunkPageSpan?
        public var text: String?

        public init(chunkId: String? = nil, fileId: String? = nil, pageSpan: Google.VertexAI.GoogleCloudAiplatformV1RagChunkPageSpan? = nil, text: String? = nil) {
            self.chunkId = chunkId
            self.fileId = fileId
            self.pageSpan = pageSpan
            self.text = text
        }
    }
}
