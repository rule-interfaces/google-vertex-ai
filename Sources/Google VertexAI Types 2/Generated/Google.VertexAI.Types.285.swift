import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrajectoryPrecisionResults: Hashable, Sendable, JSON.Coded {
        @Named("trajectoryPrecisionMetricValues")
        public var trajectoryPrecisionMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1TrajectoryPrecisionMetricValue]?

        public init(trajectoryPrecisionMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1TrajectoryPrecisionMetricValue]? = nil) {
            self.trajectoryPrecisionMetricValues = trajectoryPrecisionMetricValues
        }
    }
}
