import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListEntityTypesResponse: Hashable, Sendable, JSON.Coded {
        @Named("entityTypes")
        public var entityTypes: [Google.VertexAI.GoogleCloudAiplatformV1EntityType]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(entityTypes: [Google.VertexAI.GoogleCloudAiplatformV1EntityType]? = nil, nextPageToken: String? = nil) {
            self.entityTypes = entityTypes
            self.nextPageToken = nextPageToken
        }
    }
}
