import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NotebookExecutionJobDataformRepositorySource: Hashable, Sendable, JSON.Coded {
        @Named("commitSha")
        public var commitSha: String?
        @Named("dataformRepositoryResourceName")
        public var dataformRepositoryResourceName: String?

        public init(commitSha: String? = nil, dataformRepositoryResourceName: String? = nil) {
            self.commitSha = commitSha
            self.dataformRepositoryResourceName = dataformRepositoryResourceName
        }
    }
}
