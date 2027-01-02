import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ImportEvaluationSetRequestInteractionsSource: Hashable, Sendable, JSON.Coded {
        @Named("geminiAgentConfig")
        public var geminiAgentConfig: Google.VertexAI.GoogleCloudAiplatformV1GeminiAgentConfig?
        public var interactions: [String]?

        public init(geminiAgentConfig: Google.VertexAI.GoogleCloudAiplatformV1GeminiAgentConfig? = nil, interactions: [String]? = nil) {
            self.geminiAgentConfig = geminiAgentConfig
            self.interactions = interactions
        }
    }
}
