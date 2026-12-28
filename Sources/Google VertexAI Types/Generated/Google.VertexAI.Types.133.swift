import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineContextSpec: Hashable, Sendable, JSON.Coded {
        @Named("memoryBankConfig")
        public var memoryBankConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfig?

        public init(memoryBankConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfig? = nil) {
            self.memoryBankConfig = memoryBankConfig
        }
    }
}
