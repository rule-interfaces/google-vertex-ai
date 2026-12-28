import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrajectoryAnyOrderMatchInput: Hashable, Sendable, JSON.Coded {
        public var instances: [Google.VertexAI.GoogleCloudAiplatformV1TrajectoryAnyOrderMatchInstance]?
        @Named("metricSpec")
        public var metricSpec: JSON?

        public init(instances: [Google.VertexAI.GoogleCloudAiplatformV1TrajectoryAnyOrderMatchInstance]? = nil, metricSpec: JSON? = nil) {
            self.instances = instances
            self.metricSpec = metricSpec
        }
    }
}
