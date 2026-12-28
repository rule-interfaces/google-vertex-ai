import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1GoogleMaps: Hashable, Sendable, JSON.Coded {
        @Named("enableWidget")
        public var enableWidget: Bool?
        public var latitude: Double?
        public var longitude: Double?

        public init(enableWidget: Bool? = nil, latitude: Double? = nil, longitude: Double? = nil) {
            self.enableWidget = enableWidget
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}
