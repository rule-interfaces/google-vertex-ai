import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ToolParameterKeyMatchResults: Hashable, Sendable, JSON.Coded {
        @Named("toolParameterKeyMatchMetricValues")
        public var toolParameterKeyMatchMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKeyMatchMetricValue]?

        public init(toolParameterKeyMatchMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKeyMatchMetricValue]? = nil) {
            self.toolParameterKeyMatchMetricValues = toolParameterKeyMatchMetricValues
        }
    }
}
