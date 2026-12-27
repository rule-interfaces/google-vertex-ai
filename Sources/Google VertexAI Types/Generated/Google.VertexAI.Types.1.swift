import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_3
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListTuningJobsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("tuningJobs")
        public var tuningJobs: [Google.VertexAI.GoogleCloudAiplatformV1TuningJob]?

        public init(nextPageToken: String? = nil, tuningJobs: [Google.VertexAI.GoogleCloudAiplatformV1TuningJob]? = nil) {
            self.nextPageToken = nextPageToken
            self.tuningJobs = tuningJobs
        }
    }
}
