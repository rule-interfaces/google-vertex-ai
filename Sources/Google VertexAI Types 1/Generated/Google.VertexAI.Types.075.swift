import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AgentResponseCustomization: Hashable, Sendable, JSON.Coded {
        @Named("denialMessage")
        public var denialMessage: String?

        public init(denialMessage: String? = nil) {
            self.denialMessage = denialMessage
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SemanticGovernancePolicyMcpTool: Hashable, Sendable, JSON.Coded {
        @Named("mcpServer")
        public var mcpServer: String?
        public var tools: [String]?

        public init(mcpServer: String? = nil, tools: [String]? = nil) {
            self.mcpServer = mcpServer
            self.tools = tools
        }
    }
}
