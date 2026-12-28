import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListPersistentResourcesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("persistentResources")
        public var persistentResources: [Google.VertexAI.GoogleCloudAiplatformV1PersistentResource]?

        public init(nextPageToken: String? = nil, persistentResources: [Google.VertexAI.GoogleCloudAiplatformV1PersistentResource]? = nil) {
            self.nextPageToken = nextPageToken
            self.persistentResources = persistentResources
        }
    }
}
