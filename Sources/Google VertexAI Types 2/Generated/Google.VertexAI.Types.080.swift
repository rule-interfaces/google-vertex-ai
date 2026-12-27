import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListArtifactsResponse: Hashable, Sendable, JSON.Coded {
        public var artifacts: [Google.VertexAI.GoogleCloudAiplatformV1Artifact]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(artifacts: [Google.VertexAI.GoogleCloudAiplatformV1Artifact]? = nil, nextPageToken: String? = nil) {
            self.artifacts = artifacts
            self.nextPageToken = nextPageToken
        }
    }
}
