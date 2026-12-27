import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NearestNeighborQuery: Hashable, Sendable, JSON.Coded {
        public var embedding: Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQueryEmbedding?
        @Named("entityId")
        public var entityId: String?
        @Named("neighborCount")
        public var neighborCount: Int32?
        @Named("numericFilters")
        public var numericFilters: [Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQueryNumericFilter]?
        public var parameters: Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQueryParameters?
        @Named("perCrowdingAttributeNeighborCount")
        public var perCrowdingAttributeNeighborCount: Int32?
        @Named("stringFilters")
        public var stringFilters: [Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQueryStringFilter]?

        public init(
            embedding: Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQueryEmbedding? = nil,
            entityId: String? = nil,
            neighborCount: Int32? = nil,
            numericFilters: [Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQueryNumericFilter]? = nil,
            parameters: Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQueryParameters? = nil,
            perCrowdingAttributeNeighborCount: Int32? = nil,
            stringFilters: [Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQueryStringFilter]? = nil
        ) {
            self.embedding = embedding
            self.entityId = entityId
            self.neighborCount = neighborCount
            self.numericFilters = numericFilters
            self.parameters = parameters
            self.perCrowdingAttributeNeighborCount = perCrowdingAttributeNeighborCount
            self.stringFilters = stringFilters
        }
    }
}
