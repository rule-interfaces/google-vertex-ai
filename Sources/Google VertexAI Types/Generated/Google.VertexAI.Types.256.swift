public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentConfigTools: Hashable, Sendable, JSON.Coded {
        public var tool: [Google.VertexAI.GoogleCloudAiplatformV1Tool]?

        public init(tool: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil) {
            self.tool = tool
        }
    }
}
