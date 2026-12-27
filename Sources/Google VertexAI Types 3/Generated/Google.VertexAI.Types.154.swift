import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListTrainingPipelinesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("trainingPipelines")
        public var trainingPipelines: [Google.VertexAI.GoogleCloudAiplatformV1TrainingPipeline]?

        public init(nextPageToken: String? = nil, trainingPipelines: [Google.VertexAI.GoogleCloudAiplatformV1TrainingPipeline]? = nil) {
            self.nextPageToken = nextPageToken
            self.trainingPipelines = trainingPipelines
        }
    }
}
