import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentConfig: Hashable, Sendable, JSON.Coded {
        @Named("agentId")
        public var agentId: String?
        @Named("agentType")
        public var agentType: String?
        public var description: String?
        @Named("developerInstruction")
        public var developerInstruction: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInstanceData?
        @Named("subAgents")
        public var subAgents: [String]?
        public var tools: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentConfigTools?
        @Named("toolsText")
        public var toolsText: String?

        public init(
            agentId: String? = nil,
            agentType: String? = nil,
            description: String? = nil,
            developerInstruction: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInstanceData? = nil,
            subAgents: [String]? = nil,
            tools: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentConfigTools? = nil,
            toolsText: String? = nil
        ) {
            self.agentId = agentId
            self.agentType = agentType
            self.description = description
            self.developerInstruction = developerInstruction
            self.subAgents = subAgents
            self.tools = tools
            self.toolsText = toolsText
        }
    }
}
