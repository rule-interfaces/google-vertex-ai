import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelMonitoringStatsAnomalies: Hashable, Sendable, JSON.Coded {
        @Named("anomalyCount")
        public var anomalyCount: Int32?
        @Named("deployedModelId")
        public var deployedModelId: String?
        @Named("featureStats")
        public var featureStats: [Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringStatsAnomaliesFeatureHistoricStatsAnomalies]?
        public var objective: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringStatsAnomalies.Objective?

        public init(
            anomalyCount: Int32? = nil,
            deployedModelId: String? = nil,
            featureStats: [Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringStatsAnomaliesFeatureHistoricStatsAnomalies]? = nil,
            objective: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringStatsAnomalies.Objective? = nil
        ) {
            self.anomalyCount = anomalyCount
            self.deployedModelId = deployedModelId
            self.featureStats = featureStats
            self.objective = objective
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringStatsAnomalies.Objective {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MODEL_DEPLOYMENT_MONITORING_OBJECTIVE_TYPE_UNSPECIFIED": .modelDeploymentMonitoringObjectiveTypeUnspecified
            case "RAW_FEATURE_SKEW": .rawFeatureSkew
            case "RAW_FEATURE_DRIFT": .rawFeatureDrift
            case "FEATURE_ATTRIBUTION_SKEW": .featureAttributionSkew
            case "FEATURE_ATTRIBUTION_DRIFT": .featureAttributionDrift
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modelDeploymentMonitoringObjectiveTypeUnspecified: "MODEL_DEPLOYMENT_MONITORING_OBJECTIVE_TYPE_UNSPECIFIED"
        case .rawFeatureSkew: "RAW_FEATURE_SKEW"
        case .rawFeatureDrift: "RAW_FEATURE_DRIFT"
        case .featureAttributionSkew: "FEATURE_ATTRIBUTION_SKEW"
        case .featureAttributionDrift: "FEATURE_ATTRIBUTION_DRIFT"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringStatsAnomalies {
    public enum Objective: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modelDeploymentMonitoringObjectiveTypeUnspecified
        case rawFeatureSkew
        case rawFeatureDrift
        case featureAttributionSkew
        case featureAttributionDrift
        case other(String)
    }
}
