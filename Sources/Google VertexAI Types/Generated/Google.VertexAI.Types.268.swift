import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationRunInferenceConfigAgentRunConfigUserSimulatorConfig: Hashable, Sendable, JSON.Coded {
        @Named("maxTurn")
        public var maxTurn: Int32?
        @Named("modelConfig")
        public var modelConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig?
        @Named("modelName")
        public var modelName: String?

        @inline(never)
        public init(maxTurn: Int32? = nil, modelConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil, modelName: String? = nil) {
            self.maxTurn = maxTurn
            self.modelConfig = modelConfig
            self.modelName = modelName
        }
    }
}
