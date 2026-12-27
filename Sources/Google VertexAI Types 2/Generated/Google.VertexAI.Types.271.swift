import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExactMatchResults: Hashable, Sendable, JSON.Coded {
        @Named("exactMatchMetricValues")
        public var exactMatchMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1ExactMatchMetricValue]?

        public init(exactMatchMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1ExactMatchMetricValue]? = nil) {
            self.exactMatchMetricValues = exactMatchMetricValues
        }
    }
}
