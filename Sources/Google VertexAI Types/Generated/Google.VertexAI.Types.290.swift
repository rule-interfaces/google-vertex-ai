import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagContextsContext: Hashable, Sendable, JSON.Coded {
        public var chunk: Google.VertexAI.GoogleCloudAiplatformV1RagChunk?
        public var score: Google.ProtocolBuffers.Floating?
        @Named("sourceDisplayName")
        public var sourceDisplayName: String?
        @Named("sourceUri")
        public var sourceUri: String?
        public var text: String?

        public init(
            chunk: Google.VertexAI.GoogleCloudAiplatformV1RagChunk? = nil,
            score: Google.ProtocolBuffers.Floating? = nil,
            sourceDisplayName: String? = nil,
            sourceUri: String? = nil,
            text: String? = nil
        ) {
            self.chunk = chunk
            self.score = score
            self.sourceDisplayName = sourceDisplayName
            self.sourceUri = sourceUri
            self.text = text
        }
    }
}
