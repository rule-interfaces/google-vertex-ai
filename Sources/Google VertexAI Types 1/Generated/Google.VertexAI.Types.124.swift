import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureGroupBigQueryTimeSeries: Hashable, Sendable, JSON.Coded {
        @Named("timestampColumn")
        public var timestampColumn: String?

        public init(timestampColumn: String? = nil) {
            self.timestampColumn = timestampColumn
        }
    }
}
