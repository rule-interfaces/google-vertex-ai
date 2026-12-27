import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PipelineTaskExecutorDetailCustomJobDetail: Hashable, Sendable, JSON.Coded {
        @Named("failedJobs")
        public var failedJobs: [String]?
        public var job: String?

        public init(failedJobs: [String]? = nil, job: String? = nil) {
            self.failedJobs = failedJobs
            self.job = job
        }
    }
}
