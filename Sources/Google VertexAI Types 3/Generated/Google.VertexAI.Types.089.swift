import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListModelDeploymentMonitoringJobsResponse: Hashable, Sendable, JSON.Coded {
        @Named("modelDeploymentMonitoringJobs")
        public var modelDeploymentMonitoringJobs: [Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringJob]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(modelDeploymentMonitoringJobs: [Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringJob]? = nil, nextPageToken: String? = nil) {
            self.modelDeploymentMonitoringJobs = modelDeploymentMonitoringJobs
            self.nextPageToken = nextPageToken
        }
    }
}
