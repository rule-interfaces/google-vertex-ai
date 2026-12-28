import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrajectoryInOrderMatchResults: Hashable, Sendable, JSON.Coded {
        @Named("trajectoryInOrderMatchMetricValues")
        public var trajectoryInOrderMatchMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1TrajectoryInOrderMatchMetricValue]?

        public init(trajectoryInOrderMatchMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1TrajectoryInOrderMatchMetricValue]? = nil) {
            self.trajectoryInOrderMatchMetricValues = trajectoryInOrderMatchMetricValues
        }
    }
}
