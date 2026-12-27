public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeaturestoreMonitoringConfigThresholdConfig: Hashable, Sendable, JSON.Coded {
        public var value: Double?

        public init(value: Double? = nil) {
            self.value = value
        }
    }
}
