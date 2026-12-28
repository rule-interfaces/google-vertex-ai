import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeaturestoreMonitoringConfig: Hashable, Sendable, JSON.Coded {
        @Named("categoricalThresholdConfig")
        public var categoricalThresholdConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigThresholdConfig?
        @Named("importFeaturesAnalysis")
        public var importFeaturesAnalysis: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigImportFeaturesAnalysis?
        @Named("numericalThresholdConfig")
        public var numericalThresholdConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigThresholdConfig?
        @Named("snapshotAnalysis")
        public var snapshotAnalysis: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigSnapshotAnalysis?

        public init(
            categoricalThresholdConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigThresholdConfig? = nil,
            importFeaturesAnalysis: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigImportFeaturesAnalysis? = nil,
            numericalThresholdConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigThresholdConfig? = nil,
            snapshotAnalysis: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigSnapshotAnalysis? = nil
        ) {
            self.categoricalThresholdConfig = categoricalThresholdConfig
            self.importFeaturesAnalysis = importFeaturesAnalysis
            self.numericalThresholdConfig = numericalThresholdConfig
            self.snapshotAnalysis = snapshotAnalysis
        }
    }
}
