public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CreateDecisionRequestQuestion: Hashable, Sendable, JSON.Coded {
        public var choice: Google.VertexAI.GenaiVertexV1CreateDecisionRequestChoiceQuestion?
        public var instructions: [Google.VertexAI.GenaiVertexV1Content]?
        public var noul: Google.VertexAI.GenaiVertexV1CreateDecisionRequestNoulQuestion?
        public var score: Google.VertexAI.GenaiVertexV1CreateDecisionRequestScoreQuestion?

        public init(
            choice: Google.VertexAI.GenaiVertexV1CreateDecisionRequestChoiceQuestion? = nil,
            instructions: [Google.VertexAI.GenaiVertexV1Content]? = nil,
            noul: Google.VertexAI.GenaiVertexV1CreateDecisionRequestNoulQuestion? = nil,
            score: Google.VertexAI.GenaiVertexV1CreateDecisionRequestScoreQuestion? = nil
        ) {
            self.choice = choice
            self.instructions = instructions
            self.noul = noul
            self.score = score
        }
    }
}
