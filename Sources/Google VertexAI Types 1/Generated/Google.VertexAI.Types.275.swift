public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CreateDecisionResponseChoiceAnswer: Hashable, Sendable, JSON.Coded {
        public var choice: String?
        public var probabilities: [String: Double]?

        public init(choice: String? = nil, probabilities: [String: Double]? = nil) {
            self.choice = choice
            self.probabilities = probabilities
        }
    }
}
