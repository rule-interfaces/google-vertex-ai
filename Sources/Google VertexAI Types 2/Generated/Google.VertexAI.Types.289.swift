import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1UserScenario: Hashable, Sendable, JSON.Coded {
        @Named("conversationPlan")
        public var conversationPlan: String?
        @Named("startingPrompt")
        public var startingPrompt: String?
        @Named("testCaseTitle")
        public var testCaseTitle: String?

        public init(conversationPlan: String? = nil, startingPrompt: String? = nil, testCaseTitle: String? = nil) {
            self.conversationPlan = conversationPlan
            self.startingPrompt = startingPrompt
            self.testCaseTitle = testCaseTitle
        }
    }
}
