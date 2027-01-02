import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NearestNeighborQueryParameters: Hashable, Sendable, JSON.Coded {
        @Named("approximateNeighborCandidates")
        public var approximateNeighborCandidates: Int32?
        @Named("leafNodesSearchFraction")
        public var leafNodesSearchFraction: Google.ProtocolBuffers.Floating?

        public init(approximateNeighborCandidates: Int32? = nil, leafNodesSearchFraction: Google.ProtocolBuffers.Floating? = nil) {
            self.approximateNeighborCandidates = approximateNeighborCandidates
            self.leafNodesSearchFraction = leafNodesSearchFraction
        }
    }
}
