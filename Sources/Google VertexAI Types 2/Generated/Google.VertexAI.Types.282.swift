import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrajectoryAnyOrderMatchResults: Hashable, Sendable, JSON.Coded {
        @Named("trajectoryAnyOrderMatchMetricValues")
        public var trajectoryAnyOrderMatchMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1TrajectoryAnyOrderMatchMetricValue]?

        public init(trajectoryAnyOrderMatchMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1TrajectoryAnyOrderMatchMetricValue]? = nil) {
            self.trajectoryAnyOrderMatchMetricValues = trajectoryAnyOrderMatchMetricValues
        }
    }
}
