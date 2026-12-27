import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ToolParameterKVMatchInput: Hashable, Sendable, JSON.Coded {
        public var instances: [Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKVMatchInstance]?
        @Named("metricSpec")
        public var metricSpec: Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKVMatchSpec?

        public init(instances: [Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKVMatchInstance]? = nil, metricSpec: Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKVMatchSpec? = nil) {
            self.instances = instances
            self.metricSpec = metricSpec
        }
    }
}
