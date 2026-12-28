import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GroundingMetadata: Hashable, Sendable, JSON.Coded {
        @Named("googleMapsWidgetContextToken")
        public var googleMapsWidgetContextToken: String?
        @Named("groundingChunks")
        public var groundingChunks: [Google.VertexAI.GoogleCloudAiplatformV1GroundingChunk]?
        @Named("groundingSupports")
        public var groundingSupports: [Google.VertexAI.GoogleCloudAiplatformV1GroundingSupport]?
        @Named("imageSearchQueries")
        public var imageSearchQueries: [String]?
        @Named("retrievalMetadata")
        public var retrievalMetadata: Google.VertexAI.GoogleCloudAiplatformV1RetrievalMetadata?
        @Named("retrievalQueries")
        public var retrievalQueries: [String]?
        @Named("searchEntryPoint")
        public var searchEntryPoint: Google.VertexAI.GoogleCloudAiplatformV1SearchEntryPoint?
        @Named("sourceFlaggingUris")
        public var sourceFlaggingUris: [Google.VertexAI.GoogleCloudAiplatformV1GroundingMetadataSourceFlaggingUri]?
        @Named("webSearchQueries")
        public var webSearchQueries: [String]?

        public init(
            googleMapsWidgetContextToken: String? = nil,
            groundingChunks: [Google.VertexAI.GoogleCloudAiplatformV1GroundingChunk]? = nil,
            groundingSupports: [Google.VertexAI.GoogleCloudAiplatformV1GroundingSupport]? = nil,
            imageSearchQueries: [String]? = nil,
            retrievalMetadata: Google.VertexAI.GoogleCloudAiplatformV1RetrievalMetadata? = nil,
            retrievalQueries: [String]? = nil,
            searchEntryPoint: Google.VertexAI.GoogleCloudAiplatformV1SearchEntryPoint? = nil,
            sourceFlaggingUris: [Google.VertexAI.GoogleCloudAiplatformV1GroundingMetadataSourceFlaggingUri]? = nil,
            webSearchQueries: [String]? = nil
        ) {
            self.googleMapsWidgetContextToken = googleMapsWidgetContextToken
            self.groundingChunks = groundingChunks
            self.groundingSupports = groundingSupports
            self.imageSearchQueries = imageSearchQueries
            self.retrievalMetadata = retrievalMetadata
            self.retrievalQueries = retrievalQueries
            self.searchEntryPoint = searchEntryPoint
            self.sourceFlaggingUris = sourceFlaggingUris
            self.webSearchQueries = webSearchQueries
        }
    }
}
