import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FindNeighborsRequestQuery: Hashable, Sendable, JSON.Coded {
        @Named("approximateNeighborCount")
        public var approximateNeighborCount: Int32?
        public var datapoint: Google.VertexAI.GoogleCloudAiplatformV1IndexDatapoint?
        @Named("fractionLeafNodesToSearchOverride")
        public var fractionLeafNodesToSearchOverride: Google.ProtocolBuffers.Floating?
        @Named("neighborCount")
        public var neighborCount: Int32?
        @Named("perCrowdingAttributeNeighborCount")
        public var perCrowdingAttributeNeighborCount: Int32?
        public var rrf: Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsRequestQueryRRF?

        public init(
            approximateNeighborCount: Int32? = nil,
            datapoint: Google.VertexAI.GoogleCloudAiplatformV1IndexDatapoint? = nil,
            fractionLeafNodesToSearchOverride: Google.ProtocolBuffers.Floating? = nil,
            neighborCount: Int32? = nil,
            perCrowdingAttributeNeighborCount: Int32? = nil,
            rrf: Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsRequestQueryRRF? = nil
        ) {
            self.approximateNeighborCount = approximateNeighborCount
            self.datapoint = datapoint
            self.fractionLeafNodesToSearchOverride = fractionLeafNodesToSearchOverride
            self.neighborCount = neighborCount
            self.perCrowdingAttributeNeighborCount = perCrowdingAttributeNeighborCount
            self.rrf = rrf
        }
    }
}
