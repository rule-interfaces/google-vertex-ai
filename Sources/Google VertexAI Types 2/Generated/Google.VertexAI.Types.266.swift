import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationInstanceInteractionsDataSource: Hashable, Sendable, JSON.Coded {
        @Named("geminiAgentConfig")
        public var geminiAgentConfig: Google.VertexAI.GoogleCloudAiplatformV1GeminiAgentConfig?
        public var interaction: String?

        public init(geminiAgentConfig: Google.VertexAI.GoogleCloudAiplatformV1GeminiAgentConfig? = nil, interaction: String? = nil) {
            self.geminiAgentConfig = geminiAgentConfig
            self.interaction = interaction
        }
    }
}
