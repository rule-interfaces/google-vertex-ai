public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1Function: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        public var parameters: Google.VertexAI.GenaiVertexV1Value?

        @inline(never)
        public init(description: String? = nil, name: String? = nil, parameters: Google.VertexAI.GenaiVertexV1Value? = nil) {
            self.description = description
            self.name = name
            self.parameters = parameters
        }
    }
}
