import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrajectoryRecallResults: Hashable, Sendable, JSON.Coded {
        @Named("trajectoryRecallMetricValues")
        public var trajectoryRecallMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1TrajectoryRecallMetricValue]?

        public init(trajectoryRecallMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1TrajectoryRecallMetricValue]? = nil) {
            self.trajectoryRecallMetricValues = trajectoryRecallMetricValues
        }
    }
}
