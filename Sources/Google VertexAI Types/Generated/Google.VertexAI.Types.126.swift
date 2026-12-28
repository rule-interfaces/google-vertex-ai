import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListSandboxEnvironmentTemplatesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("sandboxEnvironmentTemplates")
        public var sandboxEnvironmentTemplates: [Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplate]?

        public init(nextPageToken: String? = nil, sandboxEnvironmentTemplates: [Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplate]? = nil) {
            self.nextPageToken = nextPageToken
            self.sandboxEnvironmentTemplates = sandboxEnvironmentTemplates
        }
    }
}
