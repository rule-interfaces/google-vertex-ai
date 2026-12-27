public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AgentTool: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]?
        public var name: String?
        public var type: String?
        public var url: String?

        public init(headers: [String: String]? = nil, name: String? = nil, type: String? = nil, url: String? = nil) {
            self.headers = headers
            self.name = name
            self.type = type
            self.url = url
        }
    }
}
