import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationRunInferenceConfigAgentRunConfig: Hashable, Sendable, JSON.Coded {
        @Named("agentEngine")
        public var agentEngine: String?
        @Named("dataAgentConfig")
        public var dataAgentConfig: Google.VertexAI.GoogleCloudAiplatformV1DataAgentConfig?
        @Named("geminiAgentConfig")
        public var geminiAgentConfig: Google.VertexAI.GoogleCloudAiplatformV1GeminiAgentConfig?
        @Named("sessionInput")
        public var sessionInput: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunInferenceConfigSessionInput?
        @Named("userSimulatorConfig")
        public var userSimulatorConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunInferenceConfigAgentRunConfigUserSimulatorConfig?

        @inline(never)
        public init(
            agentEngine: String? = nil,
            dataAgentConfig: Google.VertexAI.GoogleCloudAiplatformV1DataAgentConfig? = nil,
            geminiAgentConfig: Google.VertexAI.GoogleCloudAiplatformV1GeminiAgentConfig? = nil,
            sessionInput: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunInferenceConfigSessionInput? = nil,
            userSimulatorConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunInferenceConfigAgentRunConfigUserSimulatorConfig? = nil
        ) {
            self.agentEngine = agentEngine
            self.dataAgentConfig = dataAgentConfig
            self.geminiAgentConfig = geminiAgentConfig
            self.sessionInput = sessionInput
            self.userSimulatorConfig = userSimulatorConfig
        }
    }
}
