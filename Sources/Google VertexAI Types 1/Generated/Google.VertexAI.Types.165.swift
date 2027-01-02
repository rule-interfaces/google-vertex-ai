import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NotebookRuntimeTemplateRef: Hashable, Sendable, JSON.Coded {
        @Named("notebookRuntimeTemplate")
        public var notebookRuntimeTemplate: String?

        public init(notebookRuntimeTemplate: String? = nil) {
            self.notebookRuntimeTemplate = notebookRuntimeTemplate
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityOpenTelemetry: Hashable, Sendable, JSON.Coded {
        @Named("semconvVersion")
        public var semconvVersion: String?

        public init(semconvVersion: String? = nil) {
            self.semconvVersion = semconvVersion
        }
    }
}
