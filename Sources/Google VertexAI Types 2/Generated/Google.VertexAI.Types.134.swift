import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListTensorboardExperimentsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("tensorboardExperiments")
        public var tensorboardExperiments: [Google.VertexAI.GoogleCloudAiplatformV1TensorboardExperiment]?

        public init(nextPageToken: String? = nil, tensorboardExperiments: [Google.VertexAI.GoogleCloudAiplatformV1TensorboardExperiment]? = nil) {
            self.nextPageToken = nextPageToken
            self.tensorboardExperiments = tensorboardExperiments
        }
    }
}
