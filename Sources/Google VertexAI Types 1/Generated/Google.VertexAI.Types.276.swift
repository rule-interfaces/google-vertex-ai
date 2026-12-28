public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CreateDecisionResponseNoulAnswer: Hashable, Sendable, JSON.Coded {
        public var noul: Double?

        public init(noul: Double? = nil) {
            self.noul = noul
        }
    }
}
