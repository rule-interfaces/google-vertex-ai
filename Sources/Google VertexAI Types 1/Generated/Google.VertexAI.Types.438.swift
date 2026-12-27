public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GroundingChunkMapsRoute: Hashable, Sendable, JSON.Coded {
        @Named("distanceMeters")
        public var distanceMeters: Int32?
        public var duration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("encodedPolyline")
        public var encodedPolyline: String?

        public init(distanceMeters: Int32? = nil, duration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, encodedPolyline: String? = nil) {
            self.distanceMeters = distanceMeters
            self.duration = duration
            self.encodedPolyline = encodedPolyline
        }
    }
}
