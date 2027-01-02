public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1Struct: Hashable, Sendable, JSON.Coded {
        public var fields: [Google.VertexAI.GenaiVertexV1Field]?

        public init(fields: [Google.VertexAI.GenaiVertexV1Field]? = nil) {
            self.fields = fields
        }
    }
}
