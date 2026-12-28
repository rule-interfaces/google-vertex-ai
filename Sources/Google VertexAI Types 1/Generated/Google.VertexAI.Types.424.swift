public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CodeMenderAgentConfigFileContent: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var path: String?

        public init(content: String? = nil, path: String? = nil) {
            self.content = content
            self.path = path
        }
    }
}
