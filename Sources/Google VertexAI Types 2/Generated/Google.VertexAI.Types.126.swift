import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListTensorboardTimeSeriesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("tensorboardTimeSeries")
        public var tensorboardTimeSeries: [Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries]?

        public init(nextPageToken: String? = nil, tensorboardTimeSeries: [Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries]? = nil) {
            self.nextPageToken = nextPageToken
            self.tensorboardTimeSeries = tensorboardTimeSeries
        }
    }
}
