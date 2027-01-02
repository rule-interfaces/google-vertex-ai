import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MemoryBankCustomizationConfig: Hashable, Sendable, JSON.Coded {
        @Named("consolidationConfig")
        public var consolidationConfig: Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigConsolidationConfig?
        @Named("disableNaturalLanguageMemories")
        public var disableNaturalLanguageMemories: Bool?
        @Named("enableThirdPersonMemories")
        public var enableThirdPersonMemories: Bool?
        @Named("generateMemoriesExamples")
        public var generateMemoriesExamples: [Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigGenerateMemoriesExample]?
        @Named("memoryTopics")
        public var memoryTopics: [Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopic]?
        @Named("scopeKeys")
        public var scopeKeys: [String]?

        public init(
            consolidationConfig: Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigConsolidationConfig? = nil,
            disableNaturalLanguageMemories: Bool? = nil,
            enableThirdPersonMemories: Bool? = nil,
            generateMemoriesExamples: [Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigGenerateMemoriesExample]? = nil,
            memoryTopics: [Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopic]? = nil,
            scopeKeys: [String]? = nil
        ) {
            self.consolidationConfig = consolidationConfig
            self.disableNaturalLanguageMemories = disableNaturalLanguageMemories
            self.enableThirdPersonMemories = enableThirdPersonMemories
            self.generateMemoriesExamples = generateMemoriesExamples
            self.memoryTopics = memoryTopics
            self.scopeKeys = scopeKeys
        }
    }
}
