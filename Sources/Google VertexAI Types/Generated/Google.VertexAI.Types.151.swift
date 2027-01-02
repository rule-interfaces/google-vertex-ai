import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TimeSeriesData: Hashable, Sendable, JSON.Coded {
        @Named("tensorboardTimeSeriesId")
        public var tensorboardTimeSeriesId: String?
        @Named("valueType")
        public var valueType: Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesData.ValueType?
        public var values: [Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesDataPoint]?

        public init(
            tensorboardTimeSeriesId: String? = nil,
            valueType: Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesData.ValueType? = nil,
            values: [Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesDataPoint]? = nil
        ) {
            self.tensorboardTimeSeriesId = tensorboardTimeSeriesId
            self.valueType = valueType
            self.values = values
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesData.ValueType {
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

extension Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesData {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valueTypeUnspecified
        case scalar
        case tensor
        case blobSequence
        case other(String)
    }
}
