import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FindNeighborsResponseNeighbor: Hashable, Sendable, JSON.Coded {
        public var datapoint: Google.VertexAI.GoogleCloudAiplatformV1IndexDatapoint?
        public var distance: Double?
        @Named("sparseDistance")
        public var sparseDistance: Double?

        public init(datapoint: Google.VertexAI.GoogleCloudAiplatformV1IndexDatapoint? = nil, distance: Double? = nil, sparseDistance: Double? = nil) {
            self.datapoint = datapoint
            self.distance = distance
            self.sparseDistance = sparseDistance
        }
    }
}
