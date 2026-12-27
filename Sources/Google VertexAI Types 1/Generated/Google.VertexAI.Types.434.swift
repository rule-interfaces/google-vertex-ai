public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1FileSearchResultDelta: Hashable, Sendable, JSON.Coded {
        public var result: [JSON]?

        public init(result: [JSON]? = nil) {
            self.result = result
        }
    }
}
