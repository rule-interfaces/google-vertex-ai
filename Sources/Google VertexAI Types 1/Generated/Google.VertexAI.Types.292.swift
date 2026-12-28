public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationRunMetricComputationBasedMetricSpec: Hashable, Sendable, JSON.Coded {
        public var parameters: [String: JSON]?
        public var type: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricComputationBasedMetricSpec.TypeValue?

        public init(parameters: [String: JSON]? = nil, type: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricComputationBasedMetricSpec.TypeValue? = nil) {
            self.parameters = parameters
            self.type = type
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricComputationBasedMetricSpec.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPUTATION_BASED_METRIC_TYPE_UNSPECIFIED": .computationBasedMetricTypeUnspecified
            case "EXACT_MATCH": .exactMatch
            case "BLEU": .bleu
            case "ROUGE": .rouge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .computationBasedMetricTypeUnspecified: "COMPUTATION_BASED_METRIC_TYPE_UNSPECIFIED"
        case .exactMatch: "EXACT_MATCH"
        case .bleu: "BLEU"
        case .rouge: "ROUGE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricComputationBasedMetricSpec {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case computationBasedMetricTypeUnspecified
        case exactMatch
        case bleu
        case rouge
        case other(String)
    }
}
