import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GroundingChunk: Hashable, Sendable, JSON.Coded {
        public var image: Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkImage?
        public var maps: Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkMaps?
        @Named("retrievedContext")
        public var retrievedContext: Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkRetrievedContext?
        public var web: Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkWeb?

        public init(
            image: Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkImage? = nil,
            maps: Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkMaps? = nil,
            retrievedContext: Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkRetrievedContext? = nil,
            web: Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkWeb? = nil
        ) {
            self.image = image
            self.maps = maps
            self.retrievedContext = retrievedContext
            self.web = web
        }
    }
}
