import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1UploadRagFileResponse: Hashable, Sendable, JSON.Coded {
        public var error: Google.VertexAI.GoogleRpcStatus?
        @Named("ragFile")
        public var ragFile: Google.VertexAI.GoogleCloudAiplatformV1RagFile?

        public init(error: Google.VertexAI.GoogleRpcStatus? = nil, ragFile: Google.VertexAI.GoogleCloudAiplatformV1RagFile? = nil) {
            self.error = error
            self.ragFile = ragFile
        }
    }
}
