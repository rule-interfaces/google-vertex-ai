import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Neighbor: Hashable, Sendable, JSON.Coded {
        @Named("neighborDistance")
        public var neighborDistance: Double?
        @Named("neighborId")
        public var neighborId: String?

        public init(neighborDistance: Double? = nil, neighborId: String? = nil) {
            self.neighborDistance = neighborDistance
            self.neighborId = neighborId
        }
    }
}
