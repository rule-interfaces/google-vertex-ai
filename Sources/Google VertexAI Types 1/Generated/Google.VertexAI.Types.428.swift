public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1GoogleSearchCallStepGoogleSearchCallStepArguments: Hashable, Sendable, JSON.Coded {
        public var queries: [String]?

        public init(queries: [String]? = nil) {
            self.queries = queries
        }
    }
}
