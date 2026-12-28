public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GroundingChunkWeb: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        public var title: String?
        public var uri: String?

        public init(domain: String? = nil, title: String? = nil, uri: String? = nil) {
            self.domain = domain
            self.title = title
            self.uri = uri
        }
    }
}
