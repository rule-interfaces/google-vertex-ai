public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1VertexAISearchConfig: Hashable, Sendable, JSON.Coded {
        public var datastores: [String]?
        public var engine: String?

        public init(datastores: [String]? = nil, engine: String? = nil) {
            self.datastores = datastores
            self.engine = engine
        }
    }
}
