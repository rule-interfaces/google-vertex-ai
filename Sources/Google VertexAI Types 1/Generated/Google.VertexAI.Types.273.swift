import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CreateDecisionRequestNoulQuestionCriteria: Hashable, Sendable, JSON.Coded {
        @Named("falseDescription")
        public var falseDescription: String?
        @Named("trueDescription")
        public var trueDescription: String?

        public init(falseDescription: String? = nil, trueDescription: String? = nil) {
            self.falseDescription = falseDescription
            self.trueDescription = trueDescription
        }
    }
}
