import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BleuResults: Hashable, Sendable, JSON.Coded {
        @Named("bleuMetricValues")
        public var bleuMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1BleuMetricValue]?

        public init(bleuMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1BleuMetricValue]? = nil) {
            self.bleuMetricValues = bleuMetricValues
        }
    }
}
