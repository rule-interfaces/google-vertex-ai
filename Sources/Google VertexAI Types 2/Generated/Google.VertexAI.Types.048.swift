import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureGroupBigQuery: Hashable, Sendable, JSON.Coded {
        @Named("bigQuerySource")
        public var bigQuerySource: Google.VertexAI.GoogleCloudAiplatformV1BigQuerySource?
        public var dense: Bool?
        @Named("entityIdColumns")
        public var entityIdColumns: [String]?
        @Named("staticDataSource")
        public var staticDataSource: Bool?
        @Named("timeSeries")
        public var timeSeries: Google.VertexAI.GoogleCloudAiplatformV1FeatureGroupBigQueryTimeSeries?

        public init(
            bigQuerySource: Google.VertexAI.GoogleCloudAiplatformV1BigQuerySource? = nil,
            dense: Bool? = nil,
            entityIdColumns: [String]? = nil,
            staticDataSource: Bool? = nil,
            timeSeries: Google.VertexAI.GoogleCloudAiplatformV1FeatureGroupBigQueryTimeSeries? = nil
        ) {
            self.bigQuerySource = bigQuerySource
            self.dense = dense
            self.entityIdColumns = entityIdColumns
            self.staticDataSource = staticDataSource
            self.timeSeries = timeSeries
        }
    }
}
