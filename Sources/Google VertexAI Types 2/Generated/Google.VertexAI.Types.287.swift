import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrajectorySingleToolUseResults: Hashable, Sendable, JSON.Coded {
        @Named("trajectorySingleToolUseMetricValues")
        public var trajectorySingleToolUseMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1TrajectorySingleToolUseMetricValue]?

        public init(trajectorySingleToolUseMetricValues: [Google.VertexAI.GoogleCloudAiplatformV1TrajectorySingleToolUseMetricValue]? = nil) {
            self.trajectorySingleToolUseMetricValues = trajectorySingleToolUseMetricValues
        }
    }
}
