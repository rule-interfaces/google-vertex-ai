import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CustomDetectorConfig: Hashable, Sendable, JSON.Coded {
        @Named("anomalyAnalysis")
        public var anomalyAnalysis: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigAnomalyAnalysis?
        @Named("filterCombination")
        public var filterCombination: String?
        public var filters: [Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilter]?

        public init(
            anomalyAnalysis: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigAnomalyAnalysis? = nil,
            filterCombination: String? = nil,
            filters: [Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilter]? = nil
        ) {
            self.anomalyAnalysis = anomalyAnalysis
            self.filterCombination = filterCombination
            self.filters = filters
        }
    }
}
