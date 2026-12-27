import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListMetadataStoresResponse: Hashable, Sendable, JSON.Coded {
        @Named("metadataStores")
        public var metadataStores: [Google.VertexAI.GoogleCloudAiplatformV1MetadataStore]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(metadataStores: [Google.VertexAI.GoogleCloudAiplatformV1MetadataStore]? = nil, nextPageToken: String? = nil) {
            self.metadataStores = metadataStores
            self.nextPageToken = nextPageToken
        }
    }
}
