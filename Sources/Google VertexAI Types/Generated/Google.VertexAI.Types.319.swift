public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MemoryBankCustomizationConfigGenerateMemoriesExampleConversationSourceEvent: Hashable, Sendable, JSON.Coded {
        public var content: Google.VertexAI.GoogleCloudAiplatformV1Content?

        public init(content: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil) {
            self.content = content
        }
    }
}
