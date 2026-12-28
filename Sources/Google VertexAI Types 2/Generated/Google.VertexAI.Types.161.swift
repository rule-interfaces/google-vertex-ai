import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RougeInput: Hashable, Sendable, JSON.Coded {
        public var instances: [Google.VertexAI.GoogleCloudAiplatformV1RougeInstance]?
        @Named("metricSpec")
        public var metricSpec: Google.VertexAI.GoogleCloudAiplatformV1RougeSpec?

        public init(instances: [Google.VertexAI.GoogleCloudAiplatformV1RougeInstance]? = nil, metricSpec: Google.VertexAI.GoogleCloudAiplatformV1RougeSpec? = nil) {
            self.instances = instances
            self.metricSpec = metricSpec
        }
    }
}
