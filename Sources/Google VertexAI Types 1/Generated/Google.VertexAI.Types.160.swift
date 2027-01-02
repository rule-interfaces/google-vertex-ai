public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NotebookExecutionJobWorkbenchRuntimeContainerImage: Hashable, Sendable, JSON.Coded {
        public var repository: String?
        public var tag: String?

        public init(repository: String? = nil, tag: String? = nil) {
            self.repository = repository
            self.tag = tag
        }
    }
}
