import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1RagStoreConfigRagRetrievalConfigFilter: Hashable, Sendable, JSON.Coded {
        @Named("metadataFilter")
        public var metadataFilter: String?
        @Named("vectorDistanceThreshold")
        public var vectorDistanceThreshold: Double?
        @Named("vectorSimilarityThreshold")
        public var vectorSimilarityThreshold: Double?

        public init(metadataFilter: String? = nil, vectorDistanceThreshold: Double? = nil, vectorSimilarityThreshold: Double? = nil) {
            self.metadataFilter = metadataFilter
            self.vectorDistanceThreshold = vectorDistanceThreshold
            self.vectorSimilarityThreshold = vectorSimilarityThreshold
        }
    }
}
