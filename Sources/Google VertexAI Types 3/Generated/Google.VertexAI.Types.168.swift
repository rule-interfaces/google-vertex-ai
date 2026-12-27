import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationInstance: Hashable, Sendable, JSON.Coded {
        @Named("agentData")
        public var agentData: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentData?
        @Named("agentEvalData")
        public var agentEvalData: Google.VertexAI.GoogleCloudAiplatformV1AgentData?
        @Named("interactionsDataSource")
        public var interactionsDataSource: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInteractionsDataSource?
        @Named("otherData")
        public var otherData: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceMapInstance?
        public var prompt: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInstanceData?
        public var reference: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInstanceData?
        public var response: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInstanceData?
        @Named("rubricGroups")
        public var rubricGroups: [String: Google.VertexAI.GoogleCloudAiplatformV1RubricGroup]?

        public init(
            agentData: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentData? = nil,
            agentEvalData: Google.VertexAI.GoogleCloudAiplatformV1AgentData? = nil,
            interactionsDataSource: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInteractionsDataSource? = nil,
            otherData: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceMapInstance? = nil,
            prompt: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInstanceData? = nil,
            reference: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInstanceData? = nil,
            response: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInstanceData? = nil,
            rubricGroups: [String: Google.VertexAI.GoogleCloudAiplatformV1RubricGroup]? = nil
        ) {
            self.agentData = agentData
            self.agentEvalData = agentEvalData
            self.interactionsDataSource = interactionsDataSource
            self.otherData = otherData
            self.prompt = prompt
            self.reference = reference
            self.response = response
            self.rubricGroups = rubricGroups
        }
    }
}
