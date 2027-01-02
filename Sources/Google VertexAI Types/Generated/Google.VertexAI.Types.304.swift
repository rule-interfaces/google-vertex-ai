public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1Field: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var value: Google.VertexAI.GenaiVertexV1Value?

        @inline(never)
        public init(name: String? = nil, value: Google.VertexAI.GenaiVertexV1Value? = nil) {
            self.name = name
            self.value = value
        }
    }
}
