import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CreateTensorboardTimeSeriesRequest: Hashable, Sendable, JSON.Coded {
        public var parent: String?
        @Named("tensorboardTimeSeries")
        public var tensorboardTimeSeries: Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries?
        @Named("tensorboardTimeSeriesId")
        public var tensorboardTimeSeriesId: String?

        public init(parent: String? = nil, tensorboardTimeSeries: Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries? = nil, tensorboardTimeSeriesId: String? = nil) {
            self.parent = parent
            self.tensorboardTimeSeries = tensorboardTimeSeries
            self.tensorboardTimeSeriesId = tensorboardTimeSeriesId
        }
    }
}
