import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureMonitoringStatsAnomaly: Hashable, Sendable, JSON.Coded {
        @Named("featureStatsAnomaly")
        public var featureStatsAnomaly: Google.VertexAI.GoogleCloudAiplatformV1FeatureStatsAnomaly?
        public var objective: Google.VertexAI.GoogleCloudAiplatformV1FeatureMonitoringStatsAnomaly.Objective?

        public init(
            featureStatsAnomaly: Google.VertexAI.GoogleCloudAiplatformV1FeatureStatsAnomaly? = nil,
            objective: Google.VertexAI.GoogleCloudAiplatformV1FeatureMonitoringStatsAnomaly.Objective? = nil
        ) {
            self.featureStatsAnomaly = featureStatsAnomaly
            self.objective = objective
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FeatureMonitoringStatsAnomaly.Objective {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OBJECTIVE_UNSPECIFIED": .objectiveUnspecified
            case "IMPORT_FEATURE_ANALYSIS": .importFeatureAnalysis
            case "SNAPSHOT_ANALYSIS": .snapshotAnalysis
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .objectiveUnspecified: "OBJECTIVE_UNSPECIFIED"
        case .importFeatureAnalysis: "IMPORT_FEATURE_ANALYSIS"
        case .snapshotAnalysis: "SNAPSHOT_ANALYSIS"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FeatureMonitoringStatsAnomaly {
    public enum Objective: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case objectiveUnspecified
        case importFeatureAnalysis
        case snapshotAnalysis
        case other(String)
    }
}
