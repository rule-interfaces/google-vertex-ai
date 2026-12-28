public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ArgumentsDelta: Hashable, Sendable, JSON.Coded {
        public var arguments: String?

        public init(arguments: String? = nil) {
            self.arguments = arguments
        }
    }
}
