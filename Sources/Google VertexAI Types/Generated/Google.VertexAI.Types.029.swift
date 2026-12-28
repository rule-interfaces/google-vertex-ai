import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListDataLabelingJobsResponse: Hashable, Sendable, JSON.Coded {
        @Named("dataLabelingJobs")
        public var dataLabelingJobs: [Google.VertexAI.GoogleCloudAiplatformV1DataLabelingJob]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(dataLabelingJobs: [Google.VertexAI.GoogleCloudAiplatformV1DataLabelingJob]? = nil, nextPageToken: String? = nil) {
            self.dataLabelingJobs = dataLabelingJobs
            self.nextPageToken = nextPageToken
        }
    }
}
