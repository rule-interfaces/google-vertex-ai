import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NasTrialDetail: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var parameters: String?
        @Named("searchTrial")
        public var searchTrial: Google.VertexAI.GoogleCloudAiplatformV1NasTrial?
        @Named("trainTrial")
        public var trainTrial: Google.VertexAI.GoogleCloudAiplatformV1NasTrial?

        public init(
            name: String? = nil,
            parameters: String? = nil,
            searchTrial: Google.VertexAI.GoogleCloudAiplatformV1NasTrial? = nil,
            trainTrial: Google.VertexAI.GoogleCloudAiplatformV1NasTrial? = nil
        ) {
            self.name = name
            self.parameters = parameters
            self.searchTrial = searchTrial
            self.trainTrial = trainTrial
        }
    }
}
