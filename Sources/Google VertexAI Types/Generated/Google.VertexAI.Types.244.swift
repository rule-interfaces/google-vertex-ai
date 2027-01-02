public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AgentData: Hashable, Sendable, JSON.Coded {
        public var agents: [String: Google.VertexAI.GoogleCloudAiplatformV1AgentConfig]?
        public var turns: [Google.VertexAI.GoogleCloudAiplatformV1ConversationTurn]?

        public init(agents: [String: Google.VertexAI.GoogleCloudAiplatformV1AgentConfig]? = nil, turns: [Google.VertexAI.GoogleCloudAiplatformV1ConversationTurn]? = nil) {
            self.agents = agents
            self.turns = turns
        }
    }
}
