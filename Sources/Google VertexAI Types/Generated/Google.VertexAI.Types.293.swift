import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentDataConversationTurn: Hashable, Sendable, JSON.Coded {
        public var events: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentDataAgentEvent]?
        @Named("turnId")
        public var turnId: String?
        @Named("turnIndex")
        public var turnIndex: Int32?

        public init(events: [Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentDataAgentEvent]? = nil, turnId: String? = nil, turnIndex: Int32? = nil) {
            self.events = events
            self.turnId = turnId
            self.turnIndex = turnIndex
        }
    }
}
