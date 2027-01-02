public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Tensor: Hashable, Sendable, JSON.Coded {
        @Named("boolVal")
        public var boolVal: [Bool]?
        @Named("bytesVal")
        public var bytesVal: [IETF.RFC.`4648`.Base64.Bytes]?
        @Named("doubleVal")
        public var doubleVal: [Google.ProtocolBuffers.Floating]?
        public var dtype: Google.VertexAI.GoogleCloudAiplatformV1Tensor.Dtype?
        @Named("floatVal")
        public var floatVal: [Google.ProtocolBuffers.Floating]?
        @Named("int64Val")
        public var int64Val: [Coder::Coder.Text<Int64>]?
        @Named("intVal")
        public var intVal: [Int32]?
        @Named("listVal")
        public var listVal: [Google.VertexAI.GoogleCloudAiplatformV1Tensor]?
        public var shape: [Coder::Coder.Text<Int64>]?
        @Named("stringVal")
        public var stringVal: [String]?
        @Named("structVal")
        public var structVal: [String: Google.VertexAI.GoogleCloudAiplatformV1Tensor]?
        @Named("tensorVal")
        public var tensorVal: IETF.RFC.`4648`.Base64.Bytes?
        @Named("uint64Val")
        public var uint64Val: [Coder::Coder.Text<UInt64>]?
        @Named("uintVal")
        public var uintVal: [UInt32]?

        public init(
            boolVal: [Bool]? = nil,
            bytesVal: [IETF.RFC.`4648`.Base64.Bytes]? = nil,
            doubleVal: [Google.ProtocolBuffers.Floating]? = nil,
            dtype: Google.VertexAI.GoogleCloudAiplatformV1Tensor.Dtype? = nil,
            floatVal: [Google.ProtocolBuffers.Floating]? = nil,
            int64Val: [Coder::Coder.Text<Int64>]? = nil,
            intVal: [Int32]? = nil,
            listVal: [Google.VertexAI.GoogleCloudAiplatformV1Tensor]? = nil,
            shape: [Coder::Coder.Text<Int64>]? = nil,
            stringVal: [String]? = nil,
            structVal: [String: Google.VertexAI.GoogleCloudAiplatformV1Tensor]? = nil,
            tensorVal: IETF.RFC.`4648`.Base64.Bytes? = nil,
            uint64Val: [Coder::Coder.Text<UInt64>]? = nil,
            uintVal: [UInt32]? = nil
        ) {
            self.boolVal = boolVal
            self.bytesVal = bytesVal
            self.doubleVal = doubleVal
            self.dtype = dtype
            self.floatVal = floatVal
            self.int64Val = int64Val
            self.intVal = intVal
            self.listVal = listVal
            self.shape = shape
            self.stringVal = stringVal
            self.structVal = structVal
            self.tensorVal = tensorVal
            self.uint64Val = uint64Val
            self.uintVal = uintVal
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Tensor.Dtype {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_TYPE_UNSPECIFIED": .dataTypeUnspecified
            case "BOOL": .bool
            case "STRING": .string
            case "FLOAT": .float
            case "DOUBLE": .double
            case "INT8": .int8
            case "INT16": .int16
            case "INT32": .int32
            case "INT64": .int64
            case "UINT8": .uint8
            case "UINT16": .uint16
            case "UINT32": .uint32
            case "UINT64": .uint64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataTypeUnspecified: "DATA_TYPE_UNSPECIFIED"
        case .bool: "BOOL"
        case .string: "STRING"
        case .float: "FLOAT"
        case .double: "DOUBLE"
        case .int8: "INT8"
        case .int16: "INT16"
        case .int32: "INT32"
        case .int64: "INT64"
        case .uint8: "UINT8"
        case .uint16: "UINT16"
        case .uint32: "UINT32"
        case .uint64: "UINT64"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Tensor {
    public enum Dtype: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataTypeUnspecified
        case bool
        case string
        case float
        case double
        case int8
        case int16
        case int32
        case int64
        case uint8
        case uint16
        case uint32
        case uint64
        case other(String)
    }
}
