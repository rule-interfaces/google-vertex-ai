public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Feature: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("disableMonitoring")
        public var disableMonitoring: Bool?
        public var etag: String?
        public var labels: [String: String]?
        @Named("monitoringStatsAnomalies")
        public var monitoringStatsAnomalies: [Google.VertexAI.GoogleCloudAiplatformV1FeatureMonitoringStatsAnomaly]?
        public var name: String?
        @Named("pointOfContact")
        public var pointOfContact: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("valueType")
        public var valueType: Google.VertexAI.GoogleCloudAiplatformV1Feature.ValueType?
        @Named("versionColumnName")
        public var versionColumnName: String?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            disableMonitoring: Bool? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            monitoringStatsAnomalies: [Google.VertexAI.GoogleCloudAiplatformV1FeatureMonitoringStatsAnomaly]? = nil,
            name: String? = nil,
            pointOfContact: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            valueType: Google.VertexAI.GoogleCloudAiplatformV1Feature.ValueType? = nil,
            versionColumnName: String? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.disableMonitoring = disableMonitoring
            self.etag = etag
            self.labels = labels
            self.monitoringStatsAnomalies = monitoringStatsAnomalies
            self.name = name
            self.pointOfContact = pointOfContact
            self.updateTime = updateTime
            self.valueType = valueType
            self.versionColumnName = versionColumnName
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Feature.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VALUE_TYPE_UNSPECIFIED": .valueTypeUnspecified
            case "BOOL": .bool
            case "BOOL_ARRAY": .boolArray
            case "DOUBLE": .double
            case "DOUBLE_ARRAY": .doubleArray
            case "INT64": .int64
            case "INT64_ARRAY": .int64Array
            case "STRING": .string
            case "STRING_ARRAY": .stringArray
            case "BYTES": .bytes
            case "STRUCT": .`struct`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valueTypeUnspecified: "VALUE_TYPE_UNSPECIFIED"
        case .bool: "BOOL"
        case .boolArray: "BOOL_ARRAY"
        case .double: "DOUBLE"
        case .doubleArray: "DOUBLE_ARRAY"
        case .int64: "INT64"
        case .int64Array: "INT64_ARRAY"
        case .string: "STRING"
        case .stringArray: "STRING_ARRAY"
        case .bytes: "BYTES"
        case .`struct`: "STRUCT"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Feature {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valueTypeUnspecified
        case bool
        case boolArray
        case double
        case doubleArray
        case int64
        case int64Array
        case string
        case stringArray
        case bytes
        case `struct`
        case other(String)
    }
}
