import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationPrompt: Hashable, Sendable, JSON.Coded {
        @Named("agentData")
        public var agentData: Google.VertexAI.GoogleCloudAiplatformV1AgentData?
        @Named("promptTemplateData")
        public var promptTemplateData: Google.VertexAI.GoogleCloudAiplatformV1EvaluationPromptPromptTemplateData?
        public var text: String?
        @Named("userScenario")
        public var userScenario: Google.VertexAI.GoogleCloudAiplatformV1EvaluationPromptUserScenario?
        public var value: JSON?

        public init(
            agentData: Google.VertexAI.GoogleCloudAiplatformV1AgentData? = nil,
            promptTemplateData: Google.VertexAI.GoogleCloudAiplatformV1EvaluationPromptPromptTemplateData? = nil,
            text: String? = nil,
            userScenario: Google.VertexAI.GoogleCloudAiplatformV1EvaluationPromptUserScenario? = nil,
            value: JSON? = nil
        ) {
            self.agentData = agentData
            self.promptTemplateData = promptTemplateData
            self.text = text
            self.userScenario = userScenario
            self.value = value
        }
    }
}
