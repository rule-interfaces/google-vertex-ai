import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfig: Hashable, Sendable, JSON.Coded {
        @Named("customizationConfigs")
        public var customizationConfigs: [Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfig]?
        @Named("disableMemoryRevisions")
        public var disableMemoryRevisions: Bool?
        @Named("generationConfig")
        public var generationConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfigGenerationConfig?
        @Named("similaritySearchConfig")
        public var similaritySearchConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfigSimilaritySearchConfig?
        @Named("ttlConfig")
        public var ttlConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfigTtlConfig?

        public init(
            customizationConfigs: [Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfig]? = nil,
            disableMemoryRevisions: Bool? = nil,
            generationConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfigGenerationConfig? = nil,
            similaritySearchConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfigSimilaritySearchConfig? = nil,
            ttlConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfigTtlConfig? = nil
        ) {
            self.customizationConfigs = customizationConfigs
            self.disableMemoryRevisions = disableMemoryRevisions
            self.generationConfig = generationConfig
            self.similaritySearchConfig = similaritySearchConfig
            self.ttlConfig = ttlConfig
        }
    }
}
