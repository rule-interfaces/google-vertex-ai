import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PairwiseMetricInput: Hashable, Sendable, JSON.Coded {
        public var instance: Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricInstance?
        @Named("metricSpec")
        public var metricSpec: Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricSpec?

        public init(instance: Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricInstance? = nil, metricSpec: Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricSpec? = nil) {
            self.instance = instance
            self.metricSpec = metricSpec
        }
    }
}
