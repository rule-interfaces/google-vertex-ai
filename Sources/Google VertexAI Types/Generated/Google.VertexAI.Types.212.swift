import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1AgentInteraction: Hashable, Sendable, JSON.Coded {
        public var agent: String?
        @Named("antigravityConfig")
        public var antigravityConfig: Google.VertexAI.GenaiVertexV1AntigravityAgentConfig?
        @Named("codeMenderConfig")
        public var codeMenderConfig: Google.VertexAI.GenaiVertexV1CodeMenderAgentConfig?
        @Named("deepResearchConfig")
        public var deepResearchConfig: Google.VertexAI.GenaiVertexV1DeepResearchAgentConfig?
        @Named("dynamicConfig")
        public var dynamicConfig: Google.VertexAI.GenaiVertexV1DynamicAgentConfig?

        public init(
            agent: String? = nil,
            antigravityConfig: Google.VertexAI.GenaiVertexV1AntigravityAgentConfig? = nil,
            codeMenderConfig: Google.VertexAI.GenaiVertexV1CodeMenderAgentConfig? = nil,
            deepResearchConfig: Google.VertexAI.GenaiVertexV1DeepResearchAgentConfig? = nil,
            dynamicConfig: Google.VertexAI.GenaiVertexV1DynamicAgentConfig? = nil
        ) {
            self.agent = agent
            self.antigravityConfig = antigravityConfig
            self.codeMenderConfig = codeMenderConfig
            self.deepResearchConfig = deepResearchConfig
            self.dynamicConfig = dynamicConfig
        }
    }
}
