import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NearestNeighborQueryParameters: Hashable, Sendable, JSON.Coded {
        @Named("approximateNeighborCandidates")
        public var approximateNeighborCandidates: Int32?
        @Named("leafNodesSearchFraction")
        public var leafNodesSearchFraction: Double?

        public init(approximateNeighborCandidates: Int32? = nil, leafNodesSearchFraction: Double? = nil) {
            self.approximateNeighborCandidates = approximateNeighborCandidates
            self.leafNodesSearchFraction = leafNodesSearchFraction
        }
    }
}
