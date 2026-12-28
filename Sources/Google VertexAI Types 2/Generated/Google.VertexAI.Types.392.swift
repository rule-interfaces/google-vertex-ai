import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GroundingChunkRetrievedContext: Hashable, Sendable, JSON.Coded {
        @Named("documentName")
        public var documentName: String?
        @Named("ragChunk")
        public var ragChunk: Google.VertexAI.GoogleCloudAiplatformV1RagChunk?
        public var text: String?
        public var title: String?
        public var uri: String?

        public init(documentName: String? = nil, ragChunk: Google.VertexAI.GoogleCloudAiplatformV1RagChunk? = nil, text: String? = nil, title: String? = nil, uri: String? = nil) {
            self.documentName = documentName
            self.ragChunk = ragChunk
            self.text = text
            self.title = title
            self.uri = uri
        }
    }
}
