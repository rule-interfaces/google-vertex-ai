import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FindNeighborsResponseNeighbor: Hashable, Sendable, JSON.Coded {
        public var datapoint: Google.VertexAI.GoogleCloudAiplatformV1IndexDatapoint?
        public var distance: Google.ProtocolBuffers.Floating?
        @Named("sparseDistance")
        public var sparseDistance: Google.ProtocolBuffers.Floating?

        public init(datapoint: Google.VertexAI.GoogleCloudAiplatformV1IndexDatapoint? = nil, distance: Google.ProtocolBuffers.Floating? = nil, sparseDistance: Google.ProtocolBuffers.Floating? = nil) {
            self.datapoint = datapoint
            self.distance = distance
            self.sparseDistance = sparseDistance
        }
    }
}
