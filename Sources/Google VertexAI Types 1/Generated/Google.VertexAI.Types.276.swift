public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CreateDecisionResponseScoreAnswer: Hashable, Sendable, JSON.Coded {
        public var legend: [String: String]?
        public var probabilities: [String: Double]?
        public var score: Double?

        public init(legend: [String: String]? = nil, probabilities: [String: Double]? = nil, score: Double? = nil) {
            self.legend = legend
            self.probabilities = probabilities
            self.score = score
        }
    }
}
