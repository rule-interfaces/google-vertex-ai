public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Explanation: Hashable, Sendable, JSON.Coded {
        public var attributions: [Google.VertexAI.GoogleCloudAiplatformV1Attribution]?
        public var neighbors: [Google.VertexAI.GoogleCloudAiplatformV1Neighbor]?

        public init(attributions: [Google.VertexAI.GoogleCloudAiplatformV1Attribution]? = nil, neighbors: [Google.VertexAI.GoogleCloudAiplatformV1Neighbor]? = nil) {
            self.attributions = attributions
            self.neighbors = neighbors
        }
    }
}
