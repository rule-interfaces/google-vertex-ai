import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FindNeighborsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nearestNeighbors")
        public var nearestNeighbors: [Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsResponseNearestNeighbors]?

        public init(nearestNeighbors: [Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsResponseNearestNeighbors]? = nil) {
            self.nearestNeighbors = nearestNeighbors
        }
    }
}
