import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MemoryBankCustomizationConfigGenerateMemoriesExample: Hashable, Sendable, JSON.Coded {
        @Named("conversationSource")
        public var conversationSource: Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigGenerateMemoriesExampleConversationSource?
        @Named("generatedMemories")
        public var generatedMemories: [Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigGenerateMemoriesExampleGeneratedMemory]?

        public init(
            conversationSource: Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigGenerateMemoriesExampleConversationSource? = nil,
            generatedMemories: [Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigGenerateMemoriesExampleGeneratedMemory]? = nil
        ) {
            self.conversationSource = conversationSource
            self.generatedMemories = generatedMemories
        }
    }
}
