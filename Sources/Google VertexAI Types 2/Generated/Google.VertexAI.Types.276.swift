import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RougeResults: Hashable, Sendable, JSON.Coded {
        @Named("rougeMetricValues")
        public var rougeMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1RougeMetricValue]?

        public init(rougeMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1RougeMetricValue]? = nil) {
            self.rougeMetricValues = rougeMetricValues
        }
    }
}
