public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1FunctionCallStep: Hashable, Sendable, JSON.Coded {
        public var arguments: Google.VertexAI.GenaiVertexV1Struct?
        public var name: String?

        public init(arguments: Google.VertexAI.GenaiVertexV1Struct? = nil, name: String? = nil) {
            self.arguments = arguments
            self.name = name
        }
    }
}
