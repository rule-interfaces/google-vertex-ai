import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrajectoryRecallInput: Hashable, Sendable, JSON.Coded {
        public var instances: [Google.VertexAI.GoogleCloudAiplatformV1TrajectoryRecallInstance]?
        @Named("metricSpec")
        public var metricSpec: JSON?

        public init(instances: [Google.VertexAI.GoogleCloudAiplatformV1TrajectoryRecallInstance]? = nil, metricSpec: JSON? = nil) {
            self.instances = instances
            self.metricSpec = metricSpec
        }
    }
}
