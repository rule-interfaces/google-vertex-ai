public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrajectoryAnyOrderMatchMetricValue: Hashable, Sendable, JSON.Coded {
        public var score: Double?

        public init(score: Double? = nil) {
            self.score = score
        }
    }
}
