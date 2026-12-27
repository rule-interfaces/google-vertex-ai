import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CodeExecutionResultDelta: Hashable, Sendable, JSON.Coded {
        @Named("isError")
        public var isError: Bool?
        public var result: String?

        public init(isError: Bool? = nil, result: String? = nil) {
            self.isError = isError
            self.result = result
        }
    }
}
