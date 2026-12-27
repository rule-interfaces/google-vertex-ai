import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CustomDetectorConfigFilter: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public var dataType: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilter.DataType?
        public var field: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterField?
        public var operation: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterOperation?
        public var value: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterValue?

        public init(
            dataType: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilter.DataType? = nil,
            field: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterField? = nil,
            operation: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterOperation? = nil,
            value: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterValue? = nil
        ) {
            self.dataType = dataType
            self.field = field
            self.operation = operation
            self.value = value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilter.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_TYPE_UNSPECIFIED": .dataTypeUnspecified
            case "STRING": .string
            case "NUMBER": .number
            case "BOOL": .bool
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataTypeUnspecified: "DATA_TYPE_UNSPECIFIED"
        case .string: "STRING"
        case .number: "NUMBER"
        case .bool: "BOOL"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilter {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataTypeUnspecified
        case string
        case number
        case bool
        case other(String)
    }
}
