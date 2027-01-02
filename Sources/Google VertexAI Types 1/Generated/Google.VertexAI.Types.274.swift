public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CreateDecisionResponseScoreAnswer: Hashable, Sendable, JSON.Coded {
        public var legend: [String: String]?
        public var probabilities: [String: Google.ProtocolBuffers.Floating]?
        public var score: Google.ProtocolBuffers.Floating?

        public init(legend: [String: String]? = nil, probabilities: [String: Google.ProtocolBuffers.Floating]? = nil, score: Google.ProtocolBuffers.Floating? = nil) {
            self.legend = legend
            self.probabilities = probabilities
            self.score = score
        }
    }
}
