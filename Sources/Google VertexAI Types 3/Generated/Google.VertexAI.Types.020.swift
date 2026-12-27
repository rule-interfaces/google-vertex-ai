import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListBatchPredictionJobsResponse: Hashable, Sendable, JSON.Coded {
        @Named("batchPredictionJobs")
        public var batchPredictionJobs: [Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJob]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(batchPredictionJobs: [Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJob]? = nil, nextPageToken: String? = nil) {
            self.batchPredictionJobs = batchPredictionJobs
            self.nextPageToken = nextPageToken
        }
    }
}
