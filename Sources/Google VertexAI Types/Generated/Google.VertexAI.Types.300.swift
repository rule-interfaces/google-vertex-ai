import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CodeExecutionResultStep: Hashable, Sendable, JSON.Coded {
        public var content: Google.VertexAI.GenaiVertexV1ContentList?
        @Named("isError")
        public var isError: Bool?
        public var result: String?

        public init(content: Google.VertexAI.GenaiVertexV1ContentList? = nil, isError: Bool? = nil, result: String? = nil) {
            self.content = content
            self.isError = isError
            self.result = result
        }
    }
}
