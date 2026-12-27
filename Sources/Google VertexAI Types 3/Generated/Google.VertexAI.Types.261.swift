public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationPromptPromptTemplateData: Hashable, Sendable, JSON.Coded {
        public var values: [String: Google.VertexAI.GoogleCloudAiplatformV1Content]?

        public init(values: [String: Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil) {
            self.values = values
        }
    }
}
