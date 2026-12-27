import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListNotebookRuntimeTemplatesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("notebookRuntimeTemplates")
        public var notebookRuntimeTemplates: [Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplate]?

        public init(nextPageToken: String? = nil, notebookRuntimeTemplates: [Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplate]? = nil) {
            self.nextPageToken = nextPageToken
            self.notebookRuntimeTemplates = notebookRuntimeTemplates
        }
    }
}
