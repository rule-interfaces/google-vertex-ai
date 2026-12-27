import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SearchModelDeploymentMonitoringStatsAnomaliesRequestStatsAnomaliesObjective: Hashable, Sendable, JSON.Coded {
        @Named("topFeatureCount")
        public var topFeatureCount: Int32?
        public var type: Google.VertexAI.GoogleCloudAiplatformV1SearchModelDeploymentMonitoringStatsAnomaliesRequestStatsAnomaliesObjective.TypeValue?

        public init(topFeatureCount: Int32? = nil, type: Google.VertexAI.GoogleCloudAiplatformV1SearchModelDeploymentMonitoringStatsAnomaliesRequestStatsAnomaliesObjective.TypeValue? = nil) {
            self.topFeatureCount = topFeatureCount
            self.type = type
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SearchModelDeploymentMonitoringStatsAnomaliesRequestStatsAnomaliesObjective.TypeValue {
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

extension Google.VertexAI.GoogleCloudAiplatformV1SearchModelDeploymentMonitoringStatsAnomaliesRequestStatsAnomaliesObjective {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modelDeploymentMonitoringObjectiveTypeUnspecified
        case rawFeatureSkew
        case rawFeatureDrift
        case featureAttributionSkew
        case featureAttributionDrift
        case other(String)
    }
}
