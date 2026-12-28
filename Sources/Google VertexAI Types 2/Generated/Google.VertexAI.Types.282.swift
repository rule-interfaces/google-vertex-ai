import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ToolParameterKVMatchResults: Hashable, Sendable, JSON.Coded {
        @Named("toolParameterKvMatchMetricValues")
        public var toolParameterKvMatchMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKVMatchMetricValue]?

        public init(toolParameterKvMatchMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKVMatchMetricValue]? = nil) {
            self.toolParameterKvMatchMetricValues = toolParameterKvMatchMetricValues
        }
    }
}
