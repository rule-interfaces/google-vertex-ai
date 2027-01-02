public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleTypeLatLng: Hashable, Sendable, JSON.Coded {
        public var latitude: Google.ProtocolBuffers.Floating?
        public var longitude: Google.ProtocolBuffers.Floating?

        public init(latitude: Google.ProtocolBuffers.Floating? = nil, longitude: Google.ProtocolBuffers.Floating? = nil) {
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}
