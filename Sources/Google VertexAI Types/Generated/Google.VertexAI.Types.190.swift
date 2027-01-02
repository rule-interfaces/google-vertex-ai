import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagFileTransformationConfig: Hashable, Sendable, JSON.Coded {
        @Named("ragFileChunkingConfig")
        public var ragFileChunkingConfig: Google.VertexAI.GoogleCloudAiplatformV1RagFileChunkingConfig?

        public init(ragFileChunkingConfig: Google.VertexAI.GoogleCloudAiplatformV1RagFileChunkingConfig? = nil) {
            self.ragFileChunkingConfig = ragFileChunkingConfig
        }
    }
}
