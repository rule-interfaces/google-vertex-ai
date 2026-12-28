import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1WriteTensorboardRunDataRequest: Hashable, Sendable, JSON.Coded {
        @Named("tensorboardRun")
        public var tensorboardRun: String?
        @Named("timeSeriesData")
        public var timeSeriesData: [Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesData]?

        public init(tensorboardRun: String? = nil, timeSeriesData: [Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesData]? = nil) {
            self.tensorboardRun = tensorboardRun
            self.timeSeriesData = timeSeriesData
        }
    }
}
