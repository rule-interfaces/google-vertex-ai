import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListMetadataSchemasResponse: Hashable, Sendable, JSON.Coded {
        @Named("metadataSchemas")
        public var metadataSchemas: [Google.VertexAI.GoogleCloudAiplatformV1MetadataSchema]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(metadataSchemas: [Google.VertexAI.GoogleCloudAiplatformV1MetadataSchema]? = nil, nextPageToken: String? = nil) {
            self.metadataSchemas = metadataSchemas
            self.nextPageToken = nextPageToken
        }
    }
}
