import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MemoryConjunctionFilter: Hashable, Sendable, JSON.Coded {
        public var filters: [Google.VertexAI.GoogleCloudAiplatformV1MemoryFilter]?

        public init(filters: [Google.VertexAI.GoogleCloudAiplatformV1MemoryFilter]? = nil) {
            self.filters = filters
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MemoryGenerationTriggerConfig: Hashable, Sendable, JSON.Coded {
        @Named("generationRule")
        public var generationRule: Google.VertexAI.GoogleCloudAiplatformV1MemoryGenerationTriggerConfigGenerationTriggerRule?

        public init(generationRule: Google.VertexAI.GoogleCloudAiplatformV1MemoryGenerationTriggerConfigGenerationTriggerRule? = nil) {
            self.generationRule = generationRule
        }
    }
}
