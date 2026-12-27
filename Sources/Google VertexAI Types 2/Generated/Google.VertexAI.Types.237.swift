public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MemoryFilter: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var negate: Bool?
        public var op: Google.VertexAI.GoogleCloudAiplatformV1MemoryFilter.Op?
        public var value: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue?

        public init(
            key: String? = nil,
            negate: Bool? = nil,
            op: Google.VertexAI.GoogleCloudAiplatformV1MemoryFilter.Op? = nil,
            value: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue? = nil
        ) {
            self.key = key
            self.negate = negate
            self.op = op
            self.value = value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1MemoryFilter.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPERATOR_UNSPECIFIED": .operatorUnspecified
            case "EQUAL": .equal
            case "GREATER_THAN": .greaterThan
            case "LESS_THAN": .lessThan
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .operatorUnspecified: "OPERATOR_UNSPECIFIED"
        case .equal: "EQUAL"
        case .greaterThan: "GREATER_THAN"
        case .lessThan: "LESS_THAN"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1MemoryFilter {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operatorUnspecified
        case equal
        case greaterThan
        case lessThan
        case other(String)
    }
}
