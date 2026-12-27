import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable: Hashable, Sendable, JSON.Coded {
        @Named("bigqueryTablePath")
        public var bigqueryTablePath: String?
        @Named("logSource")
        public var logSource: Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable.LogSource?
        @Named("logType")
        public var logType: Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable.LogType?
        @Named("requestResponseLoggingSchemaVersion")
        public var requestResponseLoggingSchemaVersion: String?

        public init(
            bigqueryTablePath: String? = nil,
            logSource: Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable.LogSource? = nil,
            logType: Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable.LogType? = nil,
            requestResponseLoggingSchemaVersion: String? = nil
        ) {
            self.bigqueryTablePath = bigqueryTablePath
            self.logSource = logSource
            self.logType = logType
            self.requestResponseLoggingSchemaVersion = requestResponseLoggingSchemaVersion
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable.LogSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOG_SOURCE_UNSPECIFIED": .logSourceUnspecified
            case "TRAINING": .training
            case "SERVING": .serving
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logSourceUnspecified: "LOG_SOURCE_UNSPECIFIED"
        case .training: "TRAINING"
        case .serving: "SERVING"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable.LogType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOG_TYPE_UNSPECIFIED": .logTypeUnspecified
            case "PREDICT": .predict
            case "EXPLAIN": .explain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logTypeUnspecified: "LOG_TYPE_UNSPECIFIED"
        case .predict: "PREDICT"
        case .explain: "EXPLAIN"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable {
    public enum LogSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logSourceUnspecified
        case training
        case serving
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable {
    public enum LogType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logTypeUnspecified
        case predict
        case explain
        case other(String)
    }
}
