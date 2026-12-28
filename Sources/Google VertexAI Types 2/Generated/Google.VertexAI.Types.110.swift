import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListSandboxEnvironmentSnapshotsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("sandboxEnvironmentSnapshots")
        public var sandboxEnvironmentSnapshots: [Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSnapshot]?

        public init(nextPageToken: String? = nil, sandboxEnvironmentSnapshots: [Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSnapshot]? = nil) {
            self.nextPageToken = nextPageToken
            self.sandboxEnvironmentSnapshots = sandboxEnvironmentSnapshots
        }
    }
}
