public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CreateDecisionRequestNoulQuestion: Hashable, Sendable, JSON.Coded {
        public var criteria: Google.VertexAI.GenaiVertexV1CreateDecisionRequestNoulQuestionCriteria?

        public init(criteria: Google.VertexAI.GenaiVertexV1CreateDecisionRequestNoulQuestionCriteria? = nil) {
            self.criteria = criteria
        }
    }
}
