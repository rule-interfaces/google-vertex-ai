import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagFileParsingConfig: Hashable, Sendable, JSON.Coded {
        @Named("layoutParser")
        public var layoutParser: Google.VertexAI.GoogleCloudAiplatformV1RagFileParsingConfigLayoutParser?
        @Named("llmParser")
        public var llmParser: Google.VertexAI.GoogleCloudAiplatformV1RagFileParsingConfigLlmParser?

        public init(
            layoutParser: Google.VertexAI.GoogleCloudAiplatformV1RagFileParsingConfigLayoutParser? = nil,
            llmParser: Google.VertexAI.GoogleCloudAiplatformV1RagFileParsingConfigLlmParser? = nil
        ) {
            self.layoutParser = layoutParser
            self.llmParser = llmParser
        }
    }
}
