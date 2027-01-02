import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1RagStoreConfigRagRetrievalConfigFilter: Hashable, Sendable, JSON.Coded {
        @Named("metadataFilter")
        public var metadataFilter: String?
        @Named("vectorDistanceThreshold")
        public var vectorDistanceThreshold: Google.ProtocolBuffers.Floating?
        @Named("vectorSimilarityThreshold")
        public var vectorSimilarityThreshold: Google.ProtocolBuffers.Floating?

        public init(metadataFilter: String? = nil, vectorDistanceThreshold: Google.ProtocolBuffers.Floating? = nil, vectorSimilarityThreshold: Google.ProtocolBuffers.Floating? = nil) {
            self.metadataFilter = metadataFilter
            self.vectorDistanceThreshold = vectorDistanceThreshold
            self.vectorSimilarityThreshold = vectorSimilarityThreshold
        }
    }
}
