import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AgentConfig: Hashable, Sendable, JSON.Coded {
        @Named("agentId")
        public var agentId: String?
        @Named("agentType")
        public var agentType: String?
        public var description: String?
        public var instruction: String?
        @Named("subAgents")
        public var subAgents: [String]?
        public var tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]?

        public init(
            agentId: String? = nil,
            agentType: String? = nil,
            description: String? = nil,
            instruction: String? = nil,
            subAgents: [String]? = nil,
            tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
        ) {
            self.agentId = agentId
            self.agentType = agentType
            self.description = description
            self.instruction = instruction
            self.subAgents = subAgents
            self.tools = tools
        }
    }
}
