import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BatchReadTensorboardTimeSeriesDataResponse: Hashable, Sendable, JSON.Coded {
        @Named("timeSeriesData")
        public var timeSeriesData: [Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesData]?

        public init(timeSeriesData: [Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesData]? = nil) {
            self.timeSeriesData = timeSeriesData
        }
    }
}
