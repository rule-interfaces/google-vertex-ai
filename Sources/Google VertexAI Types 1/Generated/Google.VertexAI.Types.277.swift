public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CustomDetectorConfigFilterOperation: Hashable, Sendable, JSON.Coded {
        public var type: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterOperation.TypeValue?

        public init(type: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterOperation.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterOperation.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "CONTAINS": .contains
            case "NOT_CONTAINS": .notContains
            case "MATCH_REGEX": .matchRegex
            case "GREATER_THAN": .greaterThan
            case "GREATER_THAN_OR_EQUALS": .greaterThanOrEquals
            case "LESS_THAN": .lessThan
            case "LESS_THAN_OR_EQUALS": .lessThanOrEquals
            case "EQUALS": .equals
            case "NOT_EQUALS": .notEquals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .contains: "CONTAINS"
        case .notContains: "NOT_CONTAINS"
        case .matchRegex: "MATCH_REGEX"
        case .greaterThan: "GREATER_THAN"
        case .greaterThanOrEquals: "GREATER_THAN_OR_EQUALS"
        case .lessThan: "LESS_THAN"
        case .lessThanOrEquals: "LESS_THAN_OR_EQUALS"
        case .equals: "EQUALS"
        case .notEquals: "NOT_EQUALS"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterOperation {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case contains
        case notContains
        case matchRegex
        case greaterThan
        case greaterThanOrEquals
        case lessThan
        case lessThanOrEquals
        case equals
        case notEquals
        case other(String)
    }
}
