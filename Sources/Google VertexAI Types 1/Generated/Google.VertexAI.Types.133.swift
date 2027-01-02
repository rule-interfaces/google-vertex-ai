import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeaturestoreMonitoringConfigSnapshotAnalysis: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool?
        @Named("monitoringIntervalDays")
        public var monitoringIntervalDays: Int32?
        @Named("stalenessDays")
        public var stalenessDays: Int32?

        public init(disabled: Bool? = nil, monitoringIntervalDays: Int32? = nil, stalenessDays: Int32? = nil) {
            self.disabled = disabled
            self.monitoringIntervalDays = monitoringIntervalDays
            self.stalenessDays = stalenessDays
        }
    }
}
