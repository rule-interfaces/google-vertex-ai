public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1UrlCitation: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var url: String?

        public init(title: String? = nil, url: String? = nil) {
            self.title = title
            self.url = url
        }
    }
}
