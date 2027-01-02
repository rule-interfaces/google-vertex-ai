public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentDataEvents: Hashable, Sendable, JSON.Coded {
        public var event: [Google.VertexAI.GoogleCloudAiplatformV1Content]?

        public init(event: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil) {
            self.event = event
        }
    }
}
