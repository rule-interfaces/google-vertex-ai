import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelMonitoringStatsAnomaliesFeatureHistoricStatsAnomalies: Hashable, Sendable, JSON.Coded {
        @Named("featureDisplayName")
        public var featureDisplayName: String?
        @Named("predictionStats")
        public var predictionStats: [Google.VertexAI.GoogleCloudAiplatformV1FeatureStatsAnomaly]?
        public var threshold: Google.VertexAI.GoogleCloudAiplatformV1ThresholdConfig?
        @Named("trainingStats")
        public var trainingStats: Google.VertexAI.GoogleCloudAiplatformV1FeatureStatsAnomaly?

        public init(
            featureDisplayName: String? = nil,
            predictionStats: [Google.VertexAI.GoogleCloudAiplatformV1FeatureStatsAnomaly]? = nil,
            threshold: Google.VertexAI.GoogleCloudAiplatformV1ThresholdConfig? = nil,
            trainingStats: Google.VertexAI.GoogleCloudAiplatformV1FeatureStatsAnomaly? = nil
        ) {
            self.featureDisplayName = featureDisplayName
            self.predictionStats = predictionStats
            self.threshold = threshold
            self.trainingStats = trainingStats
        }
    }
}
