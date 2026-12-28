import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListHyperparameterTuningJobsResponse: Hashable, Sendable, JSON.Coded {
        @Named("hyperparameterTuningJobs")
        public var hyperparameterTuningJobs: [Google.VertexAI.GoogleCloudAiplatformV1HyperparameterTuningJob]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(hyperparameterTuningJobs: [Google.VertexAI.GoogleCloudAiplatformV1HyperparameterTuningJob]? = nil, nextPageToken: String? = nil) {
            self.hyperparameterTuningJobs = hyperparameterTuningJobs
            self.nextPageToken = nextPageToken
        }
    }
}
