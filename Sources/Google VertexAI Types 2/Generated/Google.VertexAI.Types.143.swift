import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Fact: Hashable, Sendable, JSON.Coded {
        public var chunk: Google.VertexAI.GoogleCloudAiplatformV1RagChunk?
        public var query: String?
        public var score: Google.ProtocolBuffers.Floating?
        public var summary: String?
        public var title: String?
        public var uri: String?
        @Named("vectorDistance")
        public var vectorDistance: Google.ProtocolBuffers.Floating?

        public init(
            chunk: Google.VertexAI.GoogleCloudAiplatformV1RagChunk? = nil,
            query: String? = nil,
            score: Google.ProtocolBuffers.Floating? = nil,
            summary: String? = nil,
            title: String? = nil,
            uri: String? = nil,
            vectorDistance: Google.ProtocolBuffers.Floating? = nil
        ) {
            self.chunk = chunk
            self.query = query
            self.score = score
            self.summary = summary
            self.title = title
            self.uri = uri
            self.vectorDistance = vectorDistance
        }
    }
}
