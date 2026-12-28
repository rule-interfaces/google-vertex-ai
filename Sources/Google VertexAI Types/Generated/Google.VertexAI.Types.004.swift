import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1UploadRagFileConfig: Hashable, Sendable, JSON.Coded {
        @Named("ragFileTransformationConfig")
        public var ragFileTransformationConfig: Google.VertexAI.GoogleCloudAiplatformV1RagFileTransformationConfig?

        public init(ragFileTransformationConfig: Google.VertexAI.GoogleCloudAiplatformV1RagFileTransformationConfig? = nil) {
            self.ragFileTransformationConfig = ragFileTransformationConfig
        }
    }
}
