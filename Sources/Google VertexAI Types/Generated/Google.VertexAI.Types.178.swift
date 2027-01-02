import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrajectorySingleToolUseInput: Hashable, Sendable, JSON.Coded {
        public var instances: [Google.VertexAI.GoogleCloudAiplatformV1TrajectorySingleToolUseInstance]?
        @Named("metricSpec")
        public var metricSpec: Google.VertexAI.GoogleCloudAiplatformV1TrajectorySingleToolUseSpec?

        public init(instances: [Google.VertexAI.GoogleCloudAiplatformV1TrajectorySingleToolUseInstance]? = nil, metricSpec: Google.VertexAI.GoogleCloudAiplatformV1TrajectorySingleToolUseSpec? = nil) {
            self.instances = instances
            self.metricSpec = metricSpec
        }
    }
}
