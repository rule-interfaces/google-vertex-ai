import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExplainResponse: Hashable, Sendable, JSON.Coded {
        @Named("deployedModelId")
        public var deployedModelId: String?
        public var explanations: [Google.VertexAI.GoogleCloudAiplatformV1Explanation]?
        public var predictions: [JSON]?

        public init(deployedModelId: String? = nil, explanations: [Google.VertexAI.GoogleCloudAiplatformV1Explanation]? = nil, predictions: [JSON]? = nil) {
            self.deployedModelId = deployedModelId
            self.explanations = explanations
            self.predictions = predictions
        }
    }
}
