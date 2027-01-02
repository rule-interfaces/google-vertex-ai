import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationRunInferenceConfig: Hashable, Sendable, JSON.Coded {
        @Named("agentRunConfig")
        public var agentRunConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunInferenceConfigAgentRunConfig?
        public var agents: [String: Google.VertexAI.GoogleCloudAiplatformV1AgentConfig]?
        @Named("generationConfig")
        public var generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig?
        public var model: String?
        public var parallelism: Int32?
        @Named("promptTemplate")
        public var promptTemplate: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfigPromptTemplate?

        @inline(never)
        public init(
            agentRunConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunInferenceConfigAgentRunConfig? = nil,
            agents: [String: Google.VertexAI.GoogleCloudAiplatformV1AgentConfig]? = nil,
            generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
            model: String? = nil,
            parallelism: Int32? = nil,
            promptTemplate: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfigPromptTemplate? = nil
        ) {
            self.agentRunConfig = agentRunConfig
            self.agents = agents
            self.generationConfig = generationConfig
            self.model = model
            self.parallelism = parallelism
            self.promptTemplate = promptTemplate
        }
    }
}
