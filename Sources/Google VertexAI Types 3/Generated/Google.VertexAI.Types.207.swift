public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NearestNeighbors: Hashable, Sendable, JSON.Coded {
        public var neighbors: [Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborsNeighbor]?

        public init(neighbors: [Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborsNeighbor]? = nil) {
            self.neighbors = neighbors
        }
    }
}
