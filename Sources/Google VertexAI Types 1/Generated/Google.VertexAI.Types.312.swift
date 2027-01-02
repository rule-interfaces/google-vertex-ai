import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1GoogleMaps: Hashable, Sendable, JSON.Coded {
        @Named("enableWidget")
        public var enableWidget: Bool?
        public var latitude: Google.ProtocolBuffers.Floating?
        public var longitude: Google.ProtocolBuffers.Floating?

        public init(enableWidget: Bool? = nil, latitude: Google.ProtocolBuffers.Floating? = nil, longitude: Google.ProtocolBuffers.Floating? = nil) {
            self.enableWidget = enableWidget
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}
