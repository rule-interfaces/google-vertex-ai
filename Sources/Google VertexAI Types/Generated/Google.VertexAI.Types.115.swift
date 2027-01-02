import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListNotebookRuntimesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("notebookRuntimes")
        public var notebookRuntimes: [Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime]?

        public init(nextPageToken: String? = nil, notebookRuntimes: [Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime]? = nil) {
            self.nextPageToken = nextPageToken
            self.notebookRuntimes = notebookRuntimes
        }
    }
}
