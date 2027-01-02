public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CreateDecisionResponseAnswer: Hashable, Sendable, JSON.Coded {
        public var choice: Google.VertexAI.GenaiVertexV1CreateDecisionResponseChoiceAnswer?
        public var confidence: Google.ProtocolBuffers.Floating?
        public var noul: Google.VertexAI.GenaiVertexV1CreateDecisionResponseNoulAnswer?
        public var score: Google.VertexAI.GenaiVertexV1CreateDecisionResponseScoreAnswer?

        public init(
            choice: Google.VertexAI.GenaiVertexV1CreateDecisionResponseChoiceAnswer? = nil,
            confidence: Google.ProtocolBuffers.Floating? = nil,
            noul: Google.VertexAI.GenaiVertexV1CreateDecisionResponseNoulAnswer? = nil,
            score: Google.VertexAI.GenaiVertexV1CreateDecisionResponseScoreAnswer? = nil
        ) {
            self.choice = choice
            self.confidence = confidence
            self.noul = noul
            self.score = score
        }
    }
}
