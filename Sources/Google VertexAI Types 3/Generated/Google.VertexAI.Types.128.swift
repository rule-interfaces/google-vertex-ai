import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListSandboxEnvironmentsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("sandboxEnvironments")
        public var sandboxEnvironments: [Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironment]?

        public init(nextPageToken: String? = nil, sandboxEnvironments: [Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironment]? = nil) {
            self.nextPageToken = nextPageToken
            self.sandboxEnvironments = sandboxEnvironments
        }
    }
}
