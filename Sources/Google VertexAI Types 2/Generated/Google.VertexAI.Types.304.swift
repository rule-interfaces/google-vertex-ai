import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagFileChunkingConfig: Hashable, Sendable, JSON.Coded {
        @Named("fixedLengthChunking")
        public var fixedLengthChunking: Google.VertexAI.GoogleCloudAiplatformV1RagFileChunkingConfigFixedLengthChunking?

        public init(fixedLengthChunking: Google.VertexAI.GoogleCloudAiplatformV1RagFileChunkingConfigFixedLengthChunking? = nil) {
            self.fixedLengthChunking = fixedLengthChunking
        }
    }
}
