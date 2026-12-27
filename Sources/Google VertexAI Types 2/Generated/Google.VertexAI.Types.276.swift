import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ToolCallValidResults: Hashable, Sendable, JSON.Coded {
        @Named("toolCallValidMetricValues")
        public var toolCallValidMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1ToolCallValidMetricValue]?

        public init(toolCallValidMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1ToolCallValidMetricValue]? = nil) {
            self.toolCallValidMetricValues = toolCallValidMetricValues
        }
    }
}
