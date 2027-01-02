import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListCustomJobsResponse: Hashable, Sendable, JSON.Coded {
        @Named("customJobs")
        public var customJobs: [Google.VertexAI.GoogleCloudAiplatformV1CustomJob]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(customJobs: [Google.VertexAI.GoogleCloudAiplatformV1CustomJob]? = nil, nextPageToken: String? = nil) {
            self.customJobs = customJobs
            self.nextPageToken = nextPageToken
        }
    }
}
