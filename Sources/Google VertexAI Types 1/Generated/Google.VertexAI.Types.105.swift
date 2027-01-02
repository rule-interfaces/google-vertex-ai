public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CreateDecisionRequestChoiceQuestion: Hashable, Sendable, JSON.Coded {
        public var criteria: [String: String]?

        public init(criteria: [String: String]? = nil) {
            self.criteria = criteria
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CreateDecisionRequestScoreQuestion: Hashable, Sendable, JSON.Coded {
        public var criteria: [String]?

        public init(criteria: [String]? = nil) {
            self.criteria = criteria
        }
    }
}
