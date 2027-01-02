public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FindNeighborsResponseNearestNeighbors: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var neighbors: [Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsResponseNeighbor]?

        public init(id: String? = nil, neighbors: [Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsResponseNeighbor]? = nil) {
            self.id = id
            self.neighbors = neighbors
        }
    }
}
