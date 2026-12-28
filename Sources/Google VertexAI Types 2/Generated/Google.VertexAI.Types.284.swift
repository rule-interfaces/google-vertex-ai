import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrajectoryExactMatchResults: Hashable, Sendable, JSON.Coded {
        @Named("trajectoryExactMatchMetricValues")
        public var trajectoryExactMatchMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1TrajectoryExactMatchMetricValue]?

        public init(trajectoryExactMatchMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1TrajectoryExactMatchMetricValue]? = nil) {
            self.trajectoryExactMatchMetricValues = trajectoryExactMatchMetricValues
        }
    }
}
