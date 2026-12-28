import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SearchMigratableResourcesResponse: Hashable, Sendable, JSON.Coded {
        @Named("migratableResources")
        public var migratableResources: [Google.VertexAI.GoogleCloudAiplatformV1MigratableResource]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(migratableResources: [Google.VertexAI.GoogleCloudAiplatformV1MigratableResource]? = nil, nextPageToken: String? = nil) {
            self.migratableResources = migratableResources
            self.nextPageToken = nextPageToken
        }
    }
}
