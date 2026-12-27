import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ToolNameMatchResults: Hashable, Sendable, JSON.Coded {
        @Named("toolNameMatchMetricValues")
        public var toolNameMatchMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1ToolNameMatchMetricValue]?

        public init(toolNameMatchMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1ToolNameMatchMetricValue]? = nil) {
            self.toolNameMatchMetricValues = toolNameMatchMetricValues
        }
    }
}
