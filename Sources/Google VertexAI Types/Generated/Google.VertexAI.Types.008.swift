import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListRagCorporaResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("ragCorpora")
        public var ragCorpora: [Google.VertexAI.GoogleCloudAiplatformV1RagCorpus]?

        public init(nextPageToken: String? = nil, ragCorpora: [Google.VertexAI.GoogleCloudAiplatformV1RagCorpus]? = nil) {
            self.nextPageToken = nextPageToken
            self.ragCorpora = ragCorpora
        }
    }
}
