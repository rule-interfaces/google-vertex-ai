import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigPredictionDriftDetectionConfig: Hashable, Sendable, JSON.Coded {
        @Named("attributionScoreDriftThresholds")
        public var attributionScoreDriftThresholds: [String: Google.VertexAI.GoogleCloudAiplatformV1ThresholdConfig]?
        @Named("defaultDriftThreshold")
        public var defaultDriftThreshold: Google.VertexAI.GoogleCloudAiplatformV1ThresholdConfig?
        @Named("driftThresholds")
        public var driftThresholds: [String: Google.VertexAI.GoogleCloudAiplatformV1ThresholdConfig]?

        public init(
            attributionScoreDriftThresholds: [String: Google.VertexAI.GoogleCloudAiplatformV1ThresholdConfig]? = nil,
            defaultDriftThreshold: Google.VertexAI.GoogleCloudAiplatformV1ThresholdConfig? = nil,
            driftThresholds: [String: Google.VertexAI.GoogleCloudAiplatformV1ThresholdConfig]? = nil
        ) {
            self.attributionScoreDriftThresholds = attributionScoreDriftThresholds
            self.defaultDriftThreshold = defaultDriftThreshold
            self.driftThresholds = driftThresholds
        }
    }
}
