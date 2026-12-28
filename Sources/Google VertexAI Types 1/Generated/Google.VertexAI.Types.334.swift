public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecGitSource: Hashable, Sendable, JSON.Coded {
        public var dir: String?
        public var revision: String?
        public var url: String?

        public init(dir: String? = nil, revision: String? = nil, url: String? = nil) {
            self.dir = dir
            self.revision = revision
            self.url = url
        }
    }
}
