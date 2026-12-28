import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListRagFilesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("ragFiles")
        public var ragFiles: [Google.VertexAI.GoogleCloudAiplatformV1RagFile]?

        public init(nextPageToken: String? = nil, ragFiles: [Google.VertexAI.GoogleCloudAiplatformV1RagFile]? = nil) {
            self.nextPageToken = nextPageToken
            self.ragFiles = ragFiles
        }
    }
}
