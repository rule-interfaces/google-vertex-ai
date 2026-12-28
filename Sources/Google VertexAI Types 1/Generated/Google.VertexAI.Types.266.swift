public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GoogleMapsGroundingTypes: Hashable, Sendable, JSON.Coded {
        public var places: JSON?
        public var routing: JSON?

        public init(places: JSON? = nil, routing: JSON? = nil) {
            self.places = places
            self.routing = routing
        }
    }
}
