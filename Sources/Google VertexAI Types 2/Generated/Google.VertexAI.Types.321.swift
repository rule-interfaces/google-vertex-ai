import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1McpServer: Hashable, Sendable, JSON.Coded {
        @Named("allowedTools")
        public var allowedTools: [Google.VertexAI.GenaiVertexV1AllowedTools]?
        public var headers: [String: String]?
        public var name: String?
        public var url: String?

        public init(allowedTools: [Google.VertexAI.GenaiVertexV1AllowedTools]? = nil, headers: [String: String]? = nil, name: String? = nil, url: String? = nil) {
            self.allowedTools = allowedTools
            self.headers = headers
            self.name = name
            self.url = url
        }
    }
}
