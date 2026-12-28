import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1RetrievalResultDelta: Hashable, Sendable, JSON.Coded {
        @Named("isError")
        public var isError: Bool?

        public init(isError: Bool? = nil) {
            self.isError = isError
        }
    }
}
