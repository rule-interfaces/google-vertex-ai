import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationPromptUserScenario: Hashable, Sendable, JSON.Coded {
        @Named("conversationPlan")
        public var conversationPlan: String?
        @Named("startingPrompt")
        public var startingPrompt: String?

        public init(conversationPlan: String? = nil, startingPrompt: String? = nil) {
            self.conversationPlan = conversationPlan
            self.startingPrompt = startingPrompt
        }
    }
}
