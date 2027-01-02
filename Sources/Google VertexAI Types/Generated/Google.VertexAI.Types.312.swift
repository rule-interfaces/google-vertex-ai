import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1FunctionResultDelta: Hashable, Sendable, JSON.Coded {
        @Named("isError")
        public var isError: Bool?
        public var name: String?
        public var result: Google.VertexAI.GenaiVertexV1Value?

        @inline(never)
        public init(isError: Bool? = nil, name: String? = nil, result: Google.VertexAI.GenaiVertexV1Value? = nil) {
            self.isError = isError
            self.name = name
            self.result = result
        }
    }
}
