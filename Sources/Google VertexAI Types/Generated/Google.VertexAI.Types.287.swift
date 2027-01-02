import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfigGenerationConfig: Hashable, Sendable, JSON.Coded {
        @Named("generationTriggerConfig")
        public var generationTriggerConfig: Google.VertexAI.GoogleCloudAiplatformV1MemoryGenerationTriggerConfig?
        public var model: String?

        public init(generationTriggerConfig: Google.VertexAI.GoogleCloudAiplatformV1MemoryGenerationTriggerConfig? = nil, model: String? = nil) {
            self.generationTriggerConfig = generationTriggerConfig
            self.model = model
        }
    }
}
