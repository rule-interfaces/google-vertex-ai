import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NasJobOutputMultiTrialJobOutput: Hashable, Sendable, JSON.Coded {
        @Named("searchTrials")
        public var searchTrials: [Google.VertexAI.GoogleCloudAiplatformV1NasTrial]?
        @Named("trainTrials")
        public var trainTrials: [Google.VertexAI.GoogleCloudAiplatformV1NasTrial]?

        public init(searchTrials: [Google.VertexAI.GoogleCloudAiplatformV1NasTrial]? = nil, trainTrials: [Google.VertexAI.GoogleCloudAiplatformV1NasTrial]? = nil) {
            self.searchTrials = searchTrials
            self.trainTrials = trainTrials
        }
    }
}
