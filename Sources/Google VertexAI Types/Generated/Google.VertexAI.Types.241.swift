import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentData: Hashable, Sendable, JSON.Coded {
        @Named("agentConfig")
        public var agentConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentConfig?
        public var agents: [String: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentConfig]?
        @Named("developerInstruction")
        public var developerInstruction: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInstanceData?
        public var events: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentDataEvents?
        public var tools: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentDataTools?
        @Named("toolsText")
        public var toolsText: String?
        public var turns: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentDataConversationTurn]?

        public init(
            agentConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentConfig? = nil,
            agents: [String: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentConfig]? = nil,
            developerInstruction: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInstanceData? = nil,
            events: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentDataEvents? = nil,
            tools: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentDataTools? = nil,
            toolsText: String? = nil,
            turns: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentDataConversationTurn]? = nil
        ) {
            self.agentConfig = agentConfig
            self.agents = agents
            self.developerInstruction = developerInstruction
            self.events = events
            self.tools = tools
            self.toolsText = toolsText
            self.turns = turns
        }
    }
}
