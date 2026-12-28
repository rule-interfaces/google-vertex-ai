import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PipelineTaskExecutorDetailContainerDetail: Hashable, Sendable, JSON.Coded {
        @Named("failedMainJobs")
        public var failedMainJobs: [String]?
        @Named("failedPreCachingCheckJobs")
        public var failedPreCachingCheckJobs: [String]?
        @Named("mainJob")
        public var mainJob: String?
        @Named("preCachingCheckJob")
        public var preCachingCheckJob: String?

        public init(failedMainJobs: [String]? = nil, failedPreCachingCheckJobs: [String]? = nil, mainJob: String? = nil, preCachingCheckJob: String? = nil) {
            self.failedMainJobs = failedMainJobs
            self.failedPreCachingCheckJobs = failedPreCachingCheckJobs
            self.mainJob = mainJob
            self.preCachingCheckJob = preCachingCheckJob
        }
    }
}
