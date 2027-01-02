public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CreateDecisionResponseChoiceAnswer: Hashable, Sendable, JSON.Coded {
        public var choice: String?
        public var probabilities: [String: Google.ProtocolBuffers.Floating]?

        public init(choice: String? = nil, probabilities: [String: Google.ProtocolBuffers.Floating]? = nil) {
            self.choice = choice
            self.probabilities = probabilities
        }
    }
}
