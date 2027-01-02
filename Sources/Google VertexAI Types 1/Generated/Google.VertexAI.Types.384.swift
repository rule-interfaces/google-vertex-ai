import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate: Hashable, Sendable, JSON.Coded {
        @Named("comparisonOperator")
        public var comparisonOperator: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate.ComparisonOperator?
        public var value: Google.ProtocolBuffers.Floating?

        public init(
            comparisonOperator: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate.ComparisonOperator? = nil,
            value: Google.ProtocolBuffers.Floating? = nil
        ) {
            self.comparisonOperator = comparisonOperator
            self.value = value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate.ComparisonOperator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPARISON_OPERATOR_UNSPECIFIED": .comparisonOperatorUnspecified
            case "LESS": .less
            case "LESS_OR_EQUAL": .lessOrEqual
            case "EQUAL": .equal
            case "NOT_EQUAL": .notEqual
            case "GREATER_OR_EQUAL": .greaterOrEqual
            case "GREATER": .greater
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comparisonOperatorUnspecified: "COMPARISON_OPERATOR_UNSPECIFIED"
        case .less: "LESS"
        case .lessOrEqual: "LESS_OR_EQUAL"
        case .equal: "EQUAL"
        case .notEqual: "NOT_EQUAL"
        case .greaterOrEqual: "GREATER_OR_EQUAL"
        case .greater: "GREATER"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate {
    public enum ComparisonOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comparisonOperatorUnspecified
        case less
        case lessOrEqual
        case equal
        case notEqual
        case greaterOrEqual
        case greater
        case other(String)
    }
}
