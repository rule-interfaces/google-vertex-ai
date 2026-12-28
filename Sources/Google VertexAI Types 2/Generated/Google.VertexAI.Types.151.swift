import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FluencyInput: Hashable, Sendable, JSON.Coded {
        public var instance: Google.VertexAI.GoogleCloudAiplatformV1FluencyInstance?
        @Named("metricSpec")
        public var metricSpec: Google.VertexAI.GoogleCloudAiplatformV1FluencySpec?

        public init(instance: Google.VertexAI.GoogleCloudAiplatformV1FluencyInstance? = nil, metricSpec: Google.VertexAI.GoogleCloudAiplatformV1FluencySpec? = nil) {
            self.instance = instance
            self.metricSpec = metricSpec
        }
    }
}
