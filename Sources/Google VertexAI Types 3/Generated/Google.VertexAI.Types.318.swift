public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ListValue: Hashable, Sendable, JSON.Coded {
        public var values: [Google.VertexAI.GenaiVertexV1Value]?

        public init(values: [Google.VertexAI.GenaiVertexV1Value]? = nil) {
            self.values = values
        }
    }
}
