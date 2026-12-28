import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListNasJobsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nasJobs")
        public var nasJobs: [Google.VertexAI.GoogleCloudAiplatformV1NasJob]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(nasJobs: [Google.VertexAI.GoogleCloudAiplatformV1NasJob]? = nil, nextPageToken: String? = nil) {
            self.nasJobs = nasJobs
            self.nextPageToken = nextPageToken
        }
    }
}
