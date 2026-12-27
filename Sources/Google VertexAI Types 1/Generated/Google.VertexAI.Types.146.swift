public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1Error: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var message: String?

        public init(code: String? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}
