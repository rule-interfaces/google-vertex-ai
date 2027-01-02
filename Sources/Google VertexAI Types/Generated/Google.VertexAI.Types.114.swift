import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SetDefaultNotebookRuntimeTemplateResponse: Hashable, Sendable, JSON.Coded {
        @Named("notebookRuntimeTemplate")
        public var notebookRuntimeTemplate: Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplate?

        @inline(never)
        public init(notebookRuntimeTemplate: Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplate? = nil) {
            self.notebookRuntimeTemplate = notebookRuntimeTemplate
        }
    }
}
