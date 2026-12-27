import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PredictResponse: Hashable, Sendable, JSON.Coded {
        @Named("deployedModelId")
        public var deployedModelId: String?
        public var metadata: JSON?
        public var model: String?
        @Named("modelDisplayName")
        public var modelDisplayName: String?
        @Named("modelVersionId")
        public var modelVersionId: String?
        public var predictions: [JSON]?

        public init(deployedModelId: String? = nil, metadata: JSON? = nil, model: String? = nil, modelDisplayName: String? = nil, modelVersionId: String? = nil, predictions: [JSON]? = nil) {
            self.deployedModelId = deployedModelId
            self.metadata = metadata
            self.model = model
            self.modelDisplayName = modelDisplayName
            self.modelVersionId = modelVersionId
            self.predictions = predictions
        }
    }
}
