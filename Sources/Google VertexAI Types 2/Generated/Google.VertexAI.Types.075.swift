import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListMemoryRevisionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("memoryRevisions")
        public var memoryRevisions: [Google.VertexAI.GoogleCloudAiplatformV1MemoryRevision]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(memoryRevisions: [Google.VertexAI.GoogleCloudAiplatformV1MemoryRevision]? = nil, nextPageToken: String? = nil) {
            self.memoryRevisions = memoryRevisions
            self.nextPageToken = nextPageToken
        }
    }
}
