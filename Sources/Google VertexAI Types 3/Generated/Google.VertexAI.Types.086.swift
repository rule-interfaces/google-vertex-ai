import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RetrieveMemoriesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("retrievedMemories")
        public var retrievedMemories: [Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesResponseRetrievedMemory]?

        public init(nextPageToken: String? = nil, retrievedMemories: [Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesResponseRetrievedMemory]? = nil) {
            self.nextPageToken = nextPageToken
            self.retrievedMemories = retrievedMemories
        }
    }
}
