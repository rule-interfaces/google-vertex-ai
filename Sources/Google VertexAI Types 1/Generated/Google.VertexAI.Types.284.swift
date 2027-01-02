import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Neighbor: Hashable, Sendable, JSON.Coded {
        @Named("neighborDistance")
        public var neighborDistance: Google.ProtocolBuffers.Floating?
        @Named("neighborId")
        public var neighborId: String?

        public init(neighborDistance: Google.ProtocolBuffers.Floating? = nil, neighborId: String? = nil) {
            self.neighborDistance = neighborDistance
            self.neighborId = neighborId
        }
    }
}
