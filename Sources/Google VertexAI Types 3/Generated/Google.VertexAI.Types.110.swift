import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListNotebookExecutionJobsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("notebookExecutionJobs")
        public var notebookExecutionJobs: [Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJob]?

        public init(nextPageToken: String? = nil, notebookExecutionJobs: [Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJob]? = nil) {
            self.nextPageToken = nextPageToken
            self.notebookExecutionJobs = notebookExecutionJobs
        }
    }
}
