public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1IndexDatapointNumericRestriction: Hashable, Sendable, JSON.Coded {
        public var namespace: String?
        public var op: Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointNumericRestriction.Op?
        @Named("valueDouble")
        public var valueDouble: Google.ProtocolBuffers.Floating?
        @Named("valueFloat")
        public var valueFloat: Google.ProtocolBuffers.Floating?
        @Named("valueInt")
        public var valueInt: Coder::Coder.Text<Int64>?

        public init(
            namespace: String? = nil,
            op: Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointNumericRestriction.Op? = nil,
            valueDouble: Google.ProtocolBuffers.Floating? = nil,
            valueFloat: Google.ProtocolBuffers.Floating? = nil,
            valueInt: Coder::Coder.Text<Int64>? = nil
        ) {
            self.namespace = namespace
            self.op = op
            self.valueDouble = valueDouble
            self.valueFloat = valueFloat
            self.valueInt = valueInt
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointNumericRestriction.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPERATOR_UNSPECIFIED": .operatorUnspecified
            case "LESS": .less
            case "LESS_EQUAL": .lessEqual
            case "EQUAL": .equal
            case "GREATER_EQUAL": .greaterEqual
            case "GREATER": .greater
            case "NOT_EQUAL": .notEqual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .operatorUnspecified: "OPERATOR_UNSPECIFIED"
        case .less: "LESS"
        case .lessEqual: "LESS_EQUAL"
        case .equal: "EQUAL"
        case .greaterEqual: "GREATER_EQUAL"
        case .greater: "GREATER"
        case .notEqual: "NOT_EQUAL"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointNumericRestriction {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operatorUnspecified
        case less
        case lessEqual
        case equal
        case greaterEqual
        case greater
        case notEqual
        case other(String)
    }
}
