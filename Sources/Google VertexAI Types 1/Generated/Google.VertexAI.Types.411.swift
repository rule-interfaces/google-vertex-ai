public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PublisherModelDocumentation: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var title: String?

        public init(content: String? = nil, title: String? = nil) {
            self.content = content
            self.title = title
        }
    }
}
