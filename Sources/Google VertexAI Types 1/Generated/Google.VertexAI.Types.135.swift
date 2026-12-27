import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeaturestoreMonitoringConfigImportFeaturesAnalysis: Hashable, Sendable, JSON.Coded {
        @Named("anomalyDetectionBaseline")
        public var anomalyDetectionBaseline: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigImportFeaturesAnalysis.AnomalyDetectionBaseline?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigImportFeaturesAnalysis.State?

        public init(
            anomalyDetectionBaseline: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigImportFeaturesAnalysis.AnomalyDetectionBaseline? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigImportFeaturesAnalysis.State? = nil
        ) {
            self.anomalyDetectionBaseline = anomalyDetectionBaseline
            self.state = state
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigImportFeaturesAnalysis.AnomalyDetectionBaseline {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BASELINE_UNSPECIFIED": .baselineUnspecified
            case "LATEST_STATS": .latestStats
            case "MOST_RECENT_SNAPSHOT_STATS": .mostRecentSnapshotStats
            case "PREVIOUS_IMPORT_FEATURES_STATS": .previousImportFeaturesStats
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .baselineUnspecified: "BASELINE_UNSPECIFIED"
        case .latestStats: "LATEST_STATS"
        case .mostRecentSnapshotStats: "MOST_RECENT_SNAPSHOT_STATS"
        case .previousImportFeaturesStats: "PREVIOUS_IMPORT_FEATURES_STATS"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigImportFeaturesAnalysis.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "DEFAULT": .`default`
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .`default`: "DEFAULT"
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigImportFeaturesAnalysis {
    public enum AnomalyDetectionBaseline: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case baselineUnspecified
        case latestStats
        case mostRecentSnapshotStats
        case previousImportFeaturesStats
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigImportFeaturesAnalysis {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case `default`
        case enabled
        case disabled
        case other(String)
    }
}
