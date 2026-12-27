import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecDeveloperConnectConfig: Hashable, Sendable, JSON.Coded {
        public var dir: String?
        @Named("gitRepositoryLink")
        public var gitRepositoryLink: String?
        public var revision: String?

        public init(dir: String? = nil, gitRepositoryLink: String? = nil, revision: String? = nil) {
            self.dir = dir
            self.gitRepositoryLink = gitRepositoryLink
            self.revision = revision
        }
    }
}
