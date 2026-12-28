import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CreateNotebookExecutionJobRequest: Hashable, Sendable, JSON.Coded {
        @Named("notebookExecutionJob")
        public var notebookExecutionJob: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJob?
        @Named("notebookExecutionJobId")
        public var notebookExecutionJobId: String?
        public var parent: String?

        @inline(never)
        public init(notebookExecutionJob: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJob? = nil, notebookExecutionJobId: String? = nil, parent: String? = nil) {
            self.notebookExecutionJob = notebookExecutionJob
            self.notebookExecutionJobId = notebookExecutionJobId
            self.parent = parent
        }
    }
}
