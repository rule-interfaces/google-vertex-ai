public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NotebookExecutionJobWorkbenchRuntimeVmImage: Hashable, Sendable, JSON.Coded {
        public var family: String?
        public var name: String?
        public var project: String?

        public init(family: String? = nil, name: String? = nil, project: String? = nil) {
            self.family = family
            self.name = name
            self.project = project
        }
    }
}
