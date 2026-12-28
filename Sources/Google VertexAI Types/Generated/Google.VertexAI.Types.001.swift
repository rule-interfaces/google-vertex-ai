import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1UploadRagFileRequest: Hashable, Sendable, JSON.Coded {
        @Named("ragFile")
        public var ragFile: Google.VertexAI.GoogleCloudAiplatformV1RagFile
        @Named("uploadRagFileConfig")
        public var uploadRagFileConfig: Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileConfig

        public init(ragFile: Google.VertexAI.GoogleCloudAiplatformV1RagFile, uploadRagFileConfig: Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileConfig) {
            self.ragFile = ragFile
            self.uploadRagFileConfig = uploadRagFileConfig
        }
    }
}
