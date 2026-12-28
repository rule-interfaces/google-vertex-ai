import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListModelVersionCheckpointsResponse: Hashable, Sendable, JSON.Coded {
        public var checkpoints: [Google.VertexAI.GoogleCloudAiplatformV1ModelVersionCheckpoint]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(checkpoints: [Google.VertexAI.GoogleCloudAiplatformV1ModelVersionCheckpoint]? = nil, nextPageToken: String? = nil) {
            self.checkpoints = checkpoints
            self.nextPageToken = nextPageToken
        }
    }
}
