public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TunedModel: Hashable, Sendable, JSON.Coded {
        public var checkpoints: [Google.VertexAI.GoogleCloudAiplatformV1TunedModelCheckpoint]?
        public var endpoint: String?
        public var model: String?

        public init(checkpoints: [Google.VertexAI.GoogleCloudAiplatformV1TunedModelCheckpoint]? = nil, endpoint: String? = nil, model: String? = nil) {
            self.checkpoints = checkpoints
            self.endpoint = endpoint
            self.model = model
        }
    }
}
