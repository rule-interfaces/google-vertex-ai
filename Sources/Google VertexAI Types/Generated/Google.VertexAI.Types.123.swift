import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListPipelineJobsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("pipelineJobs")
        public var pipelineJobs: [Google.VertexAI.GoogleCloudAiplatformV1PipelineJob]?

        public init(nextPageToken: String? = nil, pipelineJobs: [Google.VertexAI.GoogleCloudAiplatformV1PipelineJob]? = nil) {
            self.nextPageToken = nextPageToken
            self.pipelineJobs = pipelineJobs
        }
    }
}
