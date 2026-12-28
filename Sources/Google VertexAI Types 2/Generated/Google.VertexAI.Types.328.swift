import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigTrainingPredictionSkewDetectionConfig: Hashable, Sendable, JSON.Coded {
        @Named("attributionScoreSkewThresholds")
        public var attributionScoreSkewThresholds: [String: Google.VertexAI.GoogleCloudAiplatformV1ThresholdConfig]?
        @Named("defaultSkewThreshold")
        public var defaultSkewThreshold: Google.VertexAI.GoogleCloudAiplatformV1ThresholdConfig?
        @Named("skewThresholds")
        public var skewThresholds: [String: Google.VertexAI.GoogleCloudAiplatformV1ThresholdConfig]?

        public init(
            attributionScoreSkewThresholds: [String: Google.VertexAI.GoogleCloudAiplatformV1ThresholdConfig]? = nil,
            defaultSkewThreshold: Google.VertexAI.GoogleCloudAiplatformV1ThresholdConfig? = nil,
            skewThresholds: [String: Google.VertexAI.GoogleCloudAiplatformV1ThresholdConfig]? = nil
        ) {
            self.attributionScoreSkewThresholds = attributionScoreSkewThresholds
            self.defaultSkewThreshold = defaultSkewThreshold
            self.skewThresholds = skewThresholds
        }
    }
}
