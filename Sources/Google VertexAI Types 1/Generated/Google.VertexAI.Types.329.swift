import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RayMetricSpec: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool?
        @Named("enableUsageStatsCollection")
        public var enableUsageStatsCollection: Bool?

        public init(disabled: Bool? = nil, enableUsageStatsCollection: Bool? = nil) {
            self.disabled = disabled
            self.enableUsageStatsCollection = enableUsageStatsCollection
        }
    }
}
