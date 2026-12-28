public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1UrlContextCallStepUrlContextCallStepArguments: Hashable, Sendable, JSON.Coded {
        public var urls: [String]?

        public init(urls: [String]? = nil) {
            self.urls = urls
        }
    }
}
