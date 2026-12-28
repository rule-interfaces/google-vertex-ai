import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CloudLoggingConfig: Hashable, Sendable, JSON.Coded {
        public var project: String?
        @Named("resourceLabels")
        public var resourceLabels: [String: String]?
        @Named("resourceType")
        public var resourceType: String?
        @Named("tracingContext")
        public var tracingContext: Google.VertexAI.GoogleCloudAiplatformV1CloudLoggingConfigTracingContext?

        public init(
            project: String? = nil,
            resourceLabels: [String: String]? = nil,
            resourceType: String? = nil,
            tracingContext: Google.VertexAI.GoogleCloudAiplatformV1CloudLoggingConfigTracingContext? = nil
        ) {
            self.project = project
            self.resourceLabels = resourceLabels
            self.resourceType = resourceType
            self.tracingContext = tracingContext
        }
    }
}
