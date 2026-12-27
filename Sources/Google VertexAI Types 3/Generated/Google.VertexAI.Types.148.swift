import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExportTensorboardTimeSeriesDataResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("timeSeriesDataPoints")
        public var timeSeriesDataPoints: [Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesDataPoint]?

        public init(nextPageToken: String? = nil, timeSeriesDataPoints: [Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesDataPoint]? = nil) {
            self.nextPageToken = nextPageToken
            self.timeSeriesDataPoints = timeSeriesDataPoints
        }
    }
}
