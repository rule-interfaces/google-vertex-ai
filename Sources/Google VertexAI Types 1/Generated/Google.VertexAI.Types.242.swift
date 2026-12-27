public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CodeExecutionResult: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var outcome: Google.VertexAI.GoogleCloudAiplatformV1CodeExecutionResult.Outcome?
        public var output: String?

        public init(id: String? = nil, outcome: Google.VertexAI.GoogleCloudAiplatformV1CodeExecutionResult.Outcome? = nil, output: String? = nil) {
            self.id = id
            self.outcome = outcome
            self.output = output
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1CodeExecutionResult.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OUTCOME_UNSPECIFIED": .outcomeUnspecified
            case "OUTCOME_OK": .outcomeOk
            case "OUTCOME_FAILED": .outcomeFailed
            case "OUTCOME_DEADLINE_EXCEEDED": .outcomeDeadlineExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .outcomeUnspecified: "OUTCOME_UNSPECIFIED"
        case .outcomeOk: "OUTCOME_OK"
        case .outcomeFailed: "OUTCOME_FAILED"
        case .outcomeDeadlineExceeded: "OUTCOME_DEADLINE_EXCEEDED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1CodeExecutionResult {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case outcomeUnspecified
        case outcomeOk
        case outcomeFailed
        case outcomeDeadlineExceeded
        case other(String)
    }
}
