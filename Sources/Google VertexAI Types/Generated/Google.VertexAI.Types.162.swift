import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagQuery: Hashable, Sendable, JSON.Coded {
        @Named("ragRetrievalConfig")
        public var ragRetrievalConfig: Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfig?
        public var text: String?

        public init(ragRetrievalConfig: Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfig? = nil, text: String? = nil) {
            self.ragRetrievalConfig = ragRetrievalConfig
            self.text = text
        }
    }
}
