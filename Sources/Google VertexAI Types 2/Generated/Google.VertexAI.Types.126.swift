public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TensorboardTimeSeries: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var etag: String?
        public var metadata: Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeriesMetadata?
        public var name: String?
        @Named("pluginData")
        public var pluginData: IETF.RFC.`4648`.Base64.Bytes?
        @Named("pluginName")
        public var pluginName: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("valueType")
        public var valueType: Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries.ValueType?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            etag: String? = nil,
            metadata: Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeriesMetadata? = nil,
            name: String? = nil,
            pluginData: IETF.RFC.`4648`.Base64.Bytes? = nil,
            pluginName: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            valueType: Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries.ValueType? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.etag = etag
            self.metadata = metadata
            self.name = name
            self.pluginData = pluginData
            self.pluginName = pluginName
            self.updateTime = updateTime
            self.valueType = valueType
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VALUE_TYPE_UNSPECIFIED": .valueTypeUnspecified
            case "SCALAR": .scalar
            case "TENSOR": .tensor
            case "BLOB_SEQUENCE": .blobSequence
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valueTypeUnspecified: "VALUE_TYPE_UNSPECIFIED"
        case .scalar: "SCALAR"
        case .tensor: "TENSOR"
        case .blobSequence: "BLOB_SEQUENCE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valueTypeUnspecified
        case scalar
        case tensor
        case blobSequence
        case other(String)
    }
}
